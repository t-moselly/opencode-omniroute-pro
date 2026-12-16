#!/usr/bin/env bash
# ──────────────────────────────────────────────────────────────────────
#  Automated One-Command Installer for OpenCode + OmniRoute Pro Kit
#  Supports Linux & macOS (Bash)
# ──────────────────────────────────────────────────────────────────────
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"
DOCKER_DIR="$REPO_ROOT/docker"
TMPL_DIR="$REPO_ROOT/templates"
OC_CONFIG="${XDG_CONFIG_HOME:-$HOME/.config}/opencode"

echo ""
echo "============================================================"
echo "  OpenCode + OmniRoute Multi-Agent Pro Kit — Unix Setup     "
echo "============================================================"
echo ""

# 1. Check Prerequisites
echo "[1/6] Checking prerequisites (Docker, curl, Node.js >= 22.5)..."
command -v docker >/dev/null 2>&1 || { echo "Error: docker is not installed."; exit 1; }
docker info >/dev/null 2>&1 || { echo "Error: Docker daemon is not running."; exit 1; }
command -v node >/dev/null 2>&1 || { echo "Error: Node.js (>= 22.5) is required."; exit 1; }
command -v curl >/dev/null 2>&1 || { echo "Error: curl is required."; exit 1; }
echo "  OK: Docker & Node.js ($(node --version)) are ready."

# 2. Prepare local docker/.env
echo ""
echo "[2/6] Preparing local OmniRoute .env configuration..."
ENV_FILE="$DOCKER_DIR/.env"
DASH_PASS=""

if [[ -f "$ENV_FILE" ]]; then
  DASH_PASS="$(grep -E '^INITIAL_PASSWORD=' "$ENV_FILE" | head -n1 | cut -d'=' -f2- || true)"
fi

if [[ -z "$DASH_PASS" || "$DASH_PASS" == "CHANGE_ME_MIN_8_CHARS" ]]; then
  if [[ -n "${OMNIROUTE_PASSWORD:-}" ]]; then
    DASH_PASS="$OMNIROUTE_PASSWORD"
  else
    read -r -p "  Enter a password for your local OmniRoute Dashboard (min 8 chars, Enter to auto-generate): " INPUT_PASS || true
    if [[ -z "${INPUT_PASS:-}" ]]; then
      DASH_PASS="$(node -e 'console.log(require("crypto").randomBytes(12).toString("base64url"))')"
    else
      if [[ ${#INPUT_PASS} -lt 8 ]]; then
        echo "Error: Password must be at least 8 characters."
        exit 1
      fi
      DASH_PASS="$INPUT_PASS"
    fi
  fi
  DASH_PASS="$DASH_PASS" ENV_EX="$DOCKER_DIR/.env.example" ENV_OUT="$ENV_FILE" node -e '
    const fs = require("fs");
    const tpl = fs.readFileSync(process.env.ENV_EX, "utf8");
    fs.writeFileSync(process.env.ENV_OUT, tpl.replace("CHANGE_ME_MIN_8_CHARS", process.env.DASH_PASS));
  '
  chmod 600 "$ENV_FILE"
  echo "  Created local docker/.env successfully."
fi

# 3. Start OmniRoute + Redis
echo ""
echo "[3/6] Starting OmniRoute + Redis via Docker Compose..."
docker compose --project-directory "$DOCKER_DIR" -f "$DOCKER_DIR/docker-compose.yml" up -d

echo "  Waiting for OmniRoute gateway (http://127.0.0.1:20128/healthz)..."
READY=0
for _ in $(seq 1 45); do
  if curl -fsS "http://127.0.0.1:20128/healthz" >/dev/null 2>&1; then
    READY=1
    break
  fi
  sleep 2
done
if [[ "$READY" -ne 1 ]]; then
  echo "Error: OmniRoute did not become healthy in time. Run 'docker logs omniroute'."
  exit 1
fi
echo "  OK: OmniRoute is healthy on http://127.0.0.1:20128"

# 4. Mint Local Credentials & Configure Clean Routing
echo ""
echo "[4/6] Generating local API credentials & configuring clean routing..."
TOKENS_JSON="$(DASH_PASS="$DASH_PASS" node -e '
(async () => {
  const base = "http://127.0.0.1:20128";
  const password = process.env.DASH_PASS;
  const loginRes = await fetch(base + "/api/auth/login", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ password })
  });
  if (!loginRes.ok) throw new Error("Login failed: " + loginRes.status);
  const cookie = (loginRes.headers.getSetCookie ? loginRes.headers.getSetCookie() : [loginRes.headers.get("set-cookie") || ""]).join("; ");

  const csrfRes = await fetch(base + "/api/auth/csrf", { headers: { Cookie: cookie } });
  const csrfData = await csrfRes.json().catch(() => ({}));
  const csrf = csrfData.csrfToken || csrfData.token || "";
  const mutHeaders = {
    "Content-Type": "application/json",
    "Origin": base,
    "Cookie": cookie,
    ...(csrf ? { "x-csrf-token": csrf } : {})
  };

  await fetch(base + "/api/settings", {
    method: "PATCH",
    headers: mutHeaders,
    body: JSON.stringify({
      currentPassword: password,
      excludeTosAvoid: false,
      hidePaidModels: false,
      modelVisibilityDenylist: ["cfp/*", "unc/*", "dva/*", "cxa/*", "aihorde/*", "veo-free/*", "veoaifree-web/*"]
    })
  });

  const readRes = await fetch(base + "/api/cli/connect", {
    method: "POST",
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({ password, name: "opencode-plugin-read", scope: "read" })
  });
  const readData = await readRes.json();

  const keyRes = await fetch(base + "/api/keys", {
    method: "POST",
    headers: mutHeaders,
    body: JSON.stringify({ name: "OpenCode-Local" })
  });
  const keyData = await keyRes.json();

  console.log(JSON.stringify({ apiKey: keyData.key, readToken: readData.token }));
})().catch(e => { console.error(e); process.exit(1); });
')"

# 5. Install Superpowers, GSD, Open Code Review, and Oh My OpenCode
echo ""
echo "[5/6] Installing multi-agent enhancements into $OC_CONFIG..."
mkdir -p "$OC_CONFIG/commands" "$OC_CONFIG/skills"

SP_DIR="$OC_CONFIG/superpowers"
TMP_TAR="$(mktemp -t superpowers-XXXXXX.tar.gz)"
TMP_EXT="$(mktemp -d -t superpowers-ext-XXXXXX)"
curl -fsSL -o "$TMP_TAR" "https://github.com/obra/superpowers/archive/refs/heads/main.tar.gz"
tar -xzf "$TMP_TAR" -C "$TMP_EXT"
rm -rf "$SP_DIR"
mv "$TMP_EXT/superpowers-main" "$SP_DIR"
cp -R "$SP_DIR/skills/"* "$OC_CONFIG/skills/"
rm -rf "$TMP_TAR" "$TMP_EXT"

npm install -g gsd-opencode@latest @open-code-review/cli@latest
gsd-opencode install --global

OCR_TMP="$(mktemp -d -t ocr-init-XXXXXX)"
(
  cd "$OCR_TMP"
  ocr init -t opencode --no-inject >/dev/null 2>&1 || true
  [[ -d ".opencode/commands" ]] && cp -R .opencode/commands/* "$OC_CONFIG/commands/" || true
  [[ -d ".ocr/skills" ]] && cp -R .ocr/skills/* "$OC_CONFIG/skills/" || true
)
rm -rf "$OCR_TMP"

# 6. Render OpenCode & Oh My OpenCode Configurations
echo ""
echo "[6/6] Writing OpenCode v2 & Oh My OpenCode configurations..."
[[ -f "$OC_CONFIG/opencode.json" ]] && cp "$OC_CONFIG/opencode.json" "$OC_CONFIG/opencode.backup.json"

TOKENS_JSON="$TOKENS_JSON" TMPL="$TMPL_DIR/opencode.template.json" OUT="$OC_CONFIG/opencode.json" node -e '
  const fs = require("fs");
  const { apiKey, readToken } = JSON.parse(process.env.TOKENS_JSON);
  const tpl = fs.readFileSync(process.env.TMPL, "utf8");
  const out = tpl
    .replace("{{OMNIROUTE_API_KEY}}", apiKey)
    .replace("{{OMNIROUTE_READ_TOKEN}}", readToken);
  fs.writeFileSync(process.env.OUT, out);
'
cp "$TMPL_DIR/oh-my-opencode.template.json" "$OC_CONFIG/oh-my-opencode.json"

if command -v opencode >/dev/null 2>&1; then
  opencode service restart >/dev/null 2>&1 || true
fi

echo ""
echo "============================================================"
echo "  SETUP COMPLETE! Everything is installed and connected.    "
echo "============================================================"
echo "  OmniRoute Dashboard : http://127.0.0.1:20128"
echo "  Dashboard Password  : $DASH_PASS"
echo "  OpenCode Config Dir : $OC_CONFIG"
echo ""
echo "  Next Step:"
echo "  1. Open http://127.0.0.1:20128 -> Providers -> + Add Provider"
echo "  2. Connect your free accounts (Gemini, Groq, Mistral, OpenRouter, NVIDIA, Ollama Cloud...)"
echo "  3. Launch OpenCode and start building with 'ulw', '/gsd-new-project', or '/ocr-review'!"
echo ""
