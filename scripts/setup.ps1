<#
.SYNOPSIS
    Automated One-Command Installer for OpenCode + OmniRoute Multi-Agent Pro Kit (Windows)
.DESCRIPTION
    1. Verifies Docker & Node.js (>= 22.5)
    2. Creates a local gitignored docker/.env with your chosen (or auto-generated) password
    3. Deploys OmniRoute + Redis locally on 127.0.0.1:20128 via Docker Compose
    4. Locally generates your private OmniRoute API Key & Read Token (never shared!)
    5. Installs Superpowers, GSD (Get-Shit-Done), Open Code Review (OCR), and Oh My OpenCode into ~/.config/opencode
#>
param(
    [string]$Password = ""
)

$ErrorActionPreference = "Stop"
$RepoRoot   = Split-Path -Parent $PSScriptRoot
$DockerDir  = Join-Path $RepoRoot "docker"
$TmplDir    = Join-Path $RepoRoot "templates"
$OcConfig   = Join-Path $HOME ".config\opencode"

Write-Host "`n============================================================" -ForegroundColor Cyan
Write-Host "  OpenCode + OmniRoute Multi-Agent Pro Kit — Windows Setup  " -ForegroundColor Cyan
Write-Host "============================================================`n" -ForegroundColor Cyan

# 1. Check Prerequisites
Write-Host "[1/6] Checking prerequisites (Docker & Node.js)..." -ForegroundColor Yellow
if (-not (Get-Command docker -ErrorAction SilentlyContinue)) {
    throw "Docker is not installed or not in PATH. Please install Docker Desktop first: https://www.docker.com/products/docker-desktop/"
}
docker info *> $null
if ($LASTEXITCODE -ne 0) {
    throw "Docker Desktop is installed but not running. Please open Docker Desktop, wait until it says 'Engine running', and run this script again."
}
if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
    throw "Node.js (>= 22.5) is required. Please install Node.js LTS/Current from https://nodejs.org/"
}
Write-Host "  OK: Docker & Node.js ($(node --version)) are ready.`n" -ForegroundColor Green

# 2. Prepare docker/.env locally (NO hardcoded secrets)
Write-Host "[2/6] Preparing local OmniRoute .env configuration..." -ForegroundColor Yellow
$EnvFile = Join-Path $DockerDir ".env"
$DashPass = ""

if (Test-Path $EnvFile) {
    $existingLine = Get-Content $EnvFile | Where-Object { $_ -match "^INITIAL_PASSWORD=(.+)$" } | Select-Object -First 1
    if ($existingLine -match "^INITIAL_PASSWORD=(.+)$") {
        $DashPass = $Matches[1].Trim()
    }
    Write-Host "  Found existing docker/.env — keeping existing local configuration." -ForegroundColor Gray
}

if ([string]::IsNullOrWhiteSpace($DashPass) -or $DashPass -eq "CHANGE_ME_MIN_8_CHARS") {
    if (-not [string]::IsNullOrWhiteSpace($Password)) {
        $DashPass = $Password
    } else {
        $inputPass = Read-Host "  Enter a password for your local OmniRoute Dashboard (min 8 chars, or press Enter to auto-generate)"
        if ([string]::IsNullOrWhiteSpace($inputPass)) {
            $chars = "abcdefghijkmnopqrstuvwxyzABCDEFGHJKLMNPQRSTUVWXYZ23456789!@#%"
            $rng = New-Object System.Random
            $DashPass = -join (1..16 | ForEach-Object { $chars[$rng.Next(0, $chars.Length)] })
        } else {
            if ($inputPass.Length -lt 8) {
                throw "Password must be at least 8 characters long."
            }
            $DashPass = $inputPass
        }
    }
    $envTemplate = [System.IO.File]::ReadAllText((Join-Path $DockerDir ".env.example"))
    $envContent  = $envTemplate.Replace("CHANGE_ME_MIN_8_CHARS", $DashPass)
    [System.IO.File]::WriteAllText($EnvFile, $envContent, [System.Text.UTF8Encoding]::new($false))
    Write-Host "  Created local docker/.env successfully." -ForegroundColor Green
}

# 3. Start OmniRoute + Redis via Docker Compose
Write-Host "`n[3/6] Starting OmniRoute + Redis containers via Docker Compose..." -ForegroundColor Yellow
docker compose --project-directory $DockerDir -f (Join-Path $DockerDir "docker-compose.yml") up -d
if ($LASTEXITCODE -ne 0) {
    throw "Failed to start OmniRoute via Docker Compose."
}

Write-Host "  Waiting for OmniRoute gateway (http://127.0.0.1:20128/healthz) to become ready..." -ForegroundColor Gray
$ready = $false
for ($i = 0; $i -lt 45; $i++) {
    try {
        $hz = Invoke-RestMethod -Uri "http://127.0.0.1:20128/healthz" -TimeoutSec 3
        if ($hz -eq "ok" -or $hz.status -eq "ok") {
            $ready = $true
            break
        }
    } catch {}
    Start-Sleep -Seconds 2
}
if (-not $ready) {
    throw "OmniRoute did not respond within 90 seconds. Check 'docker logs omniroute'."
}
Write-Host "  OK: OmniRoute is up and healthy on http://127.0.0.1:20128`n" -ForegroundColor Green

# 4. Mint Local API Key & Read Token + Configure Clean Routing Defaults
Write-Host "[4/6] Generating local API credentials & configuring clean routing..." -ForegroundColor Yellow
$loginBody = @{ password = $DashPass } | ConvertTo-Json
$null = Invoke-RestMethod -Method Post -Uri "http://127.0.0.1:20128/api/auth/login" -ContentType "application/json" -Body $loginBody -SessionVariable sess

$csrf = Invoke-RestMethod -Method Get -Uri "http://127.0.0.1:20128/api/auth/csrf" -WebSession $sess
$headers = @{ Origin = "http://127.0.0.1:20128" }
if ($csrf.token) { $headers["x-csrf-token"] = $csrf.token }
if ($csrf.csrfToken) { $headers["x-csrf-token"] = $csrf.csrfToken }

$settingsPatch = @{
    currentPassword         = $DashPass
    excludeTosAvoid         = $false
    hidePaidModels          = $false
    modelVisibilityDenylist = @("cfp/*", "unc/*", "dva/*", "cxa/*", "aihorde/*", "veo-free/*", "veoaifree-web/*")
} | ConvertTo-Json
$null = Invoke-RestMethod -Method Patch -Uri "http://127.0.0.1:20128/api/settings" -WebSession $sess -Headers $headers -ContentType "application/json" -Body $settingsPatch

# Mint read-scoped management token for @omniroute/opencode-plugin-v2
$readConnect = Invoke-RestMethod -Method Post -Uri "http://127.0.0.1:20128/api/cli/connect" -ContentType "application/json" -Body (@{
    password = $DashPass
    name     = "opencode-plugin-read"
    scope    = "read"
} | ConvertTo-Json)
$ReadToken = $readConnect.token

# Create inference API key (with automatic token compression enabled)
$keyRes = Invoke-RestMethod -Method Post -Uri "http://127.0.0.1:20128/api/keys" -WebSession $sess -Headers $headers -ContentType "application/json" -Body '{"name":"OpenCode-Local"}'
$ApiKey = $keyRes.key
Write-Host "  OK: Local inference API key and read token generated.`n" -ForegroundColor Green

# 5. Install Superpowers, GSD, Open Code Review, and Oh My OpenCode
Write-Host "[5/6] Installing multi-agent enhancements into OpenCode ($OcConfig)..." -ForegroundColor Yellow
New-Item -ItemType Directory -Force -Path $OcConfig, (Join-Path $OcConfig "commands"), (Join-Path $OcConfig "skills") | Out-Null

# 5a. Superpowers
$SpDir = Join-Path $OcConfig "superpowers"
$TmpZip = Join-Path ([System.IO.Path]::GetTempPath()) "superpowers-main.zip"
$TmpExt = Join-Path ([System.IO.Path]::GetTempPath()) "superpowers-extract"
Write-Host "  -> Downloading Obra Superpowers..." -ForegroundColor Gray
curl.exe -fsSL -o $TmpZip "https://github.com/obra/superpowers/archive/refs/heads/main.zip"
Remove-Item -Recurse -Force $TmpExt, $SpDir -ErrorAction SilentlyContinue
Expand-Archive -Path $TmpZip -DestinationPath $TmpExt -Force
Move-Item (Join-Path $TmpExt "superpowers-main") $SpDir -Force
Copy-Item (Join-Path $SpDir "skills\*") (Join-Path $OcConfig "skills\") -Recurse -Force
Remove-Item -Recurse -Force $TmpZip, $TmpExt -ErrorAction SilentlyContinue

# 5b. GSD-OpenCode & Open Code Review CLI
Write-Host "  -> Installing GSD-OpenCode & Open Code Review CLI via npm..." -ForegroundColor Gray
npm install -g gsd-opencode@latest @open-code-review/cli@latest
gsd-opencode install --global

$OcrTmp = Join-Path ([System.IO.Path]::GetTempPath()) "ocr-opencode-init"
Remove-Item -Recurse -Force $OcrTmp -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Force -Path $OcrTmp | Out-Null
Push-Location $OcrTmp
try {
    ocr init -t opencode --no-inject *> $null
    if (Test-Path ".opencode\commands") {
        Copy-Item ".opencode\commands\*" (Join-Path $OcConfig "commands\") -Recurse -Force
    }
    if (Test-Path ".ocr\skills") {
        Copy-Item ".ocr\skills\*" (Join-Path $OcConfig "skills\") -Recurse -Force
    }
} finally {
    Pop-Location
    Remove-Item -Recurse -Force $OcrTmp -ErrorAction SilentlyContinue
}

# 6. Write OpenCode & Oh My OpenCode Configurations
Write-Host "`n[6/6] Writing OpenCode v2 & Oh My OpenCode configurations..." -ForegroundColor Yellow
$OcJsonPath  = Join-Path $OcConfig "opencode.json"
$OmoJsonPath = Join-Path $OcConfig "oh-my-opencode.json"

if (Test-Path $OcJsonPath) {
    Copy-Item $OcJsonPath (Join-Path $OcConfig "opencode.backup.json") -Force
    Write-Host "  Backed up existing opencode.json -> opencode.backup.json" -ForegroundColor Gray
}

$ocTemplate = [System.IO.File]::ReadAllText((Join-Path $TmplDir "opencode.template.json"))
$ocRendered = $ocTemplate.Replace("{{OMNIROUTE_API_KEY}}", $ApiKey).Replace("{{OMNIROUTE_READ_TOKEN}}", $ReadToken)
[System.IO.File]::WriteAllText($OcJsonPath, $ocRendered, [System.Text.UTF8Encoding]::new($false))

Copy-Item (Join-Path $TmplDir "oh-my-opencode.template.json") $OmoJsonPath -Force

# Reload OpenCode service if present
$OcCli = $null
if (Get-Command opencode -ErrorAction SilentlyContinue) {
    $OcCli = (Get-Command opencode).Source
} elseif (Test-Path "$env:LOCALAPPDATA\Programs\ai.opencode.desktop\resources\opencode-cli.exe") {
    $OcCli = "$env:LOCALAPPDATA\Programs\ai.opencode.desktop\resources\opencode-cli.exe"
}
if ($OcCli) {
    try { & $OcCli service restart *> $null } catch {}
}

Write-Host "`n============================================================" -ForegroundColor Green
Write-Host "  SETUP COMPLETE! Everything is installed and connected.    " -ForegroundColor Green
Write-Host "============================================================" -ForegroundColor Green
Write-Host "  OmniRoute Dashboard : http://127.0.0.1:20128"
Write-Host "  Dashboard Password  : $DashPass"
Write-Host "  OpenCode Config Dir : $OcConfig"
Write-Host "`n  Next Step:" -ForegroundColor Cyan
Write-Host "  1. Open http://127.0.0.1:20128 -> Providers -> + Add Provider"
Write-Host "  2. Connect your free accounts (Gemini, Groq, Mistral, OpenRouter, NVIDIA, Ollama Cloud...)"
Write-Host "  3. Launch OpenCode and start building with 'ulw', '/gsd-new-project', or '/ocr-review'!`n"
