# 📗 Full Step-by-Step Tutorial (Zero to Multi-Agent Mastery)

Welcome to the **OpenCode + OmniRoute Multi-Agent Pro Kit** walkthrough!  
This guide walks you step-by-step through setting up a local, zero-cost-friendly AI coding powerhouse that combines **multi-provider auto-fallback** with **4 open-source multi-agent frameworks** inside **OpenCode v2**.

---

## Table of Contents
1. [How It Works](#1-how-it-works)
2. [Step 1: Install Prerequisites](#2-step-1-install-prerequisites)
3. [Step 2: Run the One-Command Automated Installer](#3-step-2-run-the-one-command-automated-installer)
4. [Step 3: Connect Free AI Providers in OmniRoute](#4-step-3-connect-free-ai-providers-in-omniroute)
5. [Step 4: Using Your Multi-Agent Team in OpenCode](#5-step-4-using-your-multi-agent-team-in-opencode)
6. [Step 5 (Optional): Build Custom Model Fallback Combos](#6-step-5-optional-build-custom-model-fallback-combos)
7. [Troubleshooting & FAQ](#7-troubleshooting--faq)

---

## 1. How It Works

1. **Never Run Out of Quota (OmniRoute):**  
   OmniRoute runs locally in Docker on `127.0.0.1:20128`. You connect multiple free-tier providers (Mistral, Google AI Studio, Groq, OpenRouter `:free`, NVIDIA, Ollama Cloud). OmniRoute automatically compresses prompts to save tokens and fails over to the next healthy provider whenever one hits a rate limit.
2. **Senior-Level Multi-Agent Engineering (OpenCode v2):**  
   Instead of cramming everything into one single-model chat until context degrades, this kit pre-installs and wires **Oh My OpenCode**, **Obra Superpowers**, **Get-Shit-Done (GSD)**, and **Open Code Review (OCR)** so specialized subagents plan, implement, test, and review in isolated clean contexts.

---

## 2. Step 1: Install Prerequisites

Make sure the following three free tools are installed on your system:

1. **Docker Desktop** (or Docker Engine + Compose v2 on Linux):  
   Download from https://www.docker.com/products/docker-desktop and **ensure Docker is running**.
2. **Node.js (`v22.5` or newer):**  
   Download from https://nodejs.org.
3. **OpenCode (`v2.x` Desktop or CLI):**  
   Download from https://opencode.ai.

---

## 3. Step 2: Run the One-Command Automated Installer

Open a terminal inside the `opencode-omniroute-pro` folder and run:

### Windows (PowerShell)
```powershell
powershell -ExecutionPolicy Bypass -File .\scripts\setup.ps1
```

### Linux & macOS (Bash)
```bash
chmod +x scripts/setup.sh
./scripts/setup.sh
```

### What the installer does locally on your machine:
1. Prompts you for a local OmniRoute Dashboard password (or press `Enter` to auto-generate a strong random password — **save the printed password!**).
2. Creates a gitignored `docker/.env` and starts `omniroute` + `omniroute-redis` via Docker Compose.
3. Mints a fresh local inference API key (`sk-...`) and a read-only catalog token (`oma_live_...`) on your machine.
4. Installs **Superpowers**, **GSD (`gsd-opencode` — 32 agents)**, **Open Code Review (`@open-code-review/cli`)**, and **Oh My OpenCode** into `~/.config/opencode` (automatically backing up any existing `opencode.json`).

---

## 4. Step 3: Connect Free AI Providers in OmniRoute

1. Open **http://127.0.0.1:20128** in your browser and sign in with your Dashboard password.
2. Navigate to **Providers → + Add Provider**.
3. Connect two or more free-tier accounts so OmniRoute can stack their quotas:
   * **Mistral** (`https://console.mistral.ai/api-keys`) — generous free tier including `Codestral` & `Devstral`.
   * **Gemini** (`https://aistudio.google.com/apikey`) — recurring free tier for `Gemini Flash / Pro`.
   * **Groq** (`https://console.groq.com/keys`) — ultra-fast free tier (~24M tokens/month).
   * **OpenRouter** (`https://openrouter.ai/settings/keys`) — check **`Import free models only`** when adding it so only `:free` models are imported!
   * **NVIDIA NIM** (`https://build.nvidia.com`) — check **`Import free models only`** when adding.
   * **Ollama Cloud / Local Ollama** (`https://ollama.com`).

> 💡 **Zero-Maintenance Sync:** With `usableOnly: true` and `modelCacheTtlMs: 60000`, any active provider you add in OmniRoute automatically appears in OpenCode within **60 seconds** — and any disabled provider automatically disappears.

---

## 5. Step 4: Using Your Multi-Agent Team in OpenCode

Restart **OpenCode** once, open any coding project, and use these workflows:

* **Autonomous Parallel Agent Team (`Oh My OpenCode`):**  
  Include **`ulw`** (`ultrawork`) in your prompt:
  ```text
  ulw Build a complete REST API for task management with validation, unit tests, and clean error handling
  ```
  The orchestrator (*Sisyphus*) delegates architecture, coding, and codebase research across parallel subagents and verifies diagnostics before finishing.
* **Automatic TDD & Subagent Discipline (`Superpowers`):**  
  Active automatically! When building features, your agent clarifies specs first, writes an implementation plan, and dispatches clean subagents per task with code review gates.
* **Spec-Driven Large Projects (`GSD` — 32 Agents):**  
  Run `/gsd-new-project`, `/gsd-plan-phase 1`, `/gsd-execute-phase 1`, or `/gsd-help` inside OpenCode chat.
* **Multi-Persona Adversarial Code Review (`Open Code Review`):**  
  Run `/ocr-review` or `/ocr-map` in chat (or run `ocr dashboard` in your terminal) so multiple reviewer personas audit and debate your changes before synthesizing prioritized fixes.

---

## 6. Step 5 (Optional): Build Custom Model Fallback Combos

Open **http://127.0.0.1:20128/dashboard/combos → + Create Combo** (or check `templates/combos.json` for inspiration) to create custom priority chains (`agent-architect`, `agent-coder`, `agent-reviewer`, `agent-fast`) tailored to your exact connected providers.

---

## 7. Troubleshooting & FAQ

* **Models don't show up after rebooting my PC?**  
  Make sure **Docker Desktop** is running. Both `omniroute` and `omniroute-redis` use `restart: unless-stopped` and start automatically with Docker.
* **How do I change my OmniRoute password?**  
  Go to `http://127.0.0.1:20128/dashboard/settings/security`. *(Note: `INITIAL_PASSWORD` in `docker/.env` only seeds the password on the very first database boot).*
