<div align="center">

# 🚀 OpenCode + OmniRoute Multi-Agent Pro Kit

**Verwandle OpenCode v2 in ein autonomes Multi-Agenten-Entwicklerteam mit lokalem KI-Routing, automatischem Fallback zwischen kostenlosen Kontingenten und Token-Komprimierung – komplett ohne hinterlegte API-Keys.**

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](./LICENSE)
[![OpenCode](https://img.shields.io/badge/OpenCode-v2.x-blue.svg)](https://opencode.ai)
[![OmniRoute](https://img.shields.io/badge/Gateway-OmniRoute%20Docker-orange.svg)](https://github.com/diegosouzapw/OmniRoute)
[![Zero Secrets](https://img.shields.io/badge/Sicherheit-Keine%20festen%20API--Keys-brightgreen.svg)](#)

**[⬇️ Projekt als ZIP herunterladen](https://github.com/t-moselly/opencode-omniroute-pro/archive/refs/heads/main.zip)** · **[📄 PDF-Anleitung herunterladen (Deutsch)](https://github.com/t-moselly/opencode-omniroute-pro/releases/download/v1.0.0/Anleitung_OpenCode_OmniRoute_DE.pdf)** · **[🇩🇪 Online-Anleitung (Deutsch)](./TUTORIAL_DE.md)**

</div>

---

## ✨ Was bietet dieses Projekt?

Dieses Repository bündelt **5 leistungsstarke Open-Source-Projekte** in einem einzigen, vollautomatischen Setup (**Installation mit nur einem Befehl**). Es sind keinerlei fremde Zugangsdaten oder Schlüssel enthalten – alle lokalen Schlüssel werden während der Installation frisch auf deinem eigenen Rechner generiert:

1. **[OmniRoute](https://github.com/diegosouzapw/OmniRoute) (via Docker):** Lokales KI-Gateway (`127.0.0.1:20128`), das mehrere kostenlose KI-Anbieter (Google Gemini, Groq, Mistral, OpenRouter `:free`, NVIDIA NIM, Ollama Cloud u. v. m.) intelligent bündelt – inklusive **automatischem Fallback in Millisekunden**, sobald ein Modell sein Limit erreicht, sowie **automatischer Token-Komprimierung**.
2. **[Oh My OpenCode / OpenAgent](https://github.com/code-yeongyu/oh-my-openagent):** Erweitert OpenCode um ein paralleles Multi-Agenten-Team (*Sisyphus, Hephaestus, Oracle, Momus, Librarian, Explore*) inklusive `ulw`-Modus (*Ultrawork*).
3. **[Obra Superpowers](https://github.com/obra/superpowers):** Professioneller Software-Engineering-Workflow (Anforderungsanalyse → Architekturplan → parallele Sub-Agenten → Test-Driven Development → Code-Review).
4. **[Get-Shit-Done (GSD)](https://github.com/rokicool/gsd-opencode):** Strukturiertes Projekt-Framework gegen Context-Verlust bei großen Projekten mit **32 spezialisierten Agenten** (`/gsd-new-project`, `/gsd-plan-phase`, `/gsd-execute-phase`).
5. **[Open Code Review (OCR)](https://github.com/spencermarx/open-code-review):** Unabhängiges Multi-Agenten-Team zur automatischen Fehlersuche und Sicherheitsprüfung im Code (`/ocr-review`, `/ocr-map`).

---

## 🏗️ Systemarchitektur

```mermaid
flowchart TD
    User["Entwickler in OpenCode Desktop / CLI"] --> Plugins["Multi-Agenten-System in OpenCode v2"]
    Plugins --> OMO["Oh My OpenCode (ulw)"]
    Plugins --> SP["Superpowers (TDD & Sub-Agenten)"]
    Plugins --> GSD["GSD (32 Spezial-Agenten)"]
    Plugins --> OCR["Open Code Review (/ocr-review)"]
    OMO & SP & GSD & OCR --> Gateway["OmniRoute Lokales Gateway (Docker 127.0.0.1:20128)"]
    Gateway --> P1["Mistral Free (~1 Mrd. Tokens/Monat)"]
    Gateway --> P2["Google Gemini AI Studio"]
    Gateway --> P3["Groq (~24 Mio. Tokens/Monat)"]
    Gateway --> P4["OpenRouter (:free), NVIDIA NIM & Ollama Cloud"]
```

---

## ⚡ Schnellinstallation mit einem Befehl

### Voraussetzungen
1. **[Docker Desktop](https://www.docker.com/products/docker-desktop/)** (installiert und im Hintergrund geöffnet).
2. **[Node.js](https://nodejs.org/)** (Version `22.5` oder neuer, LTS empfohlen).
3. **[OpenCode](https://opencode.ai/)** (Version `2.x` Desktop-App oder CLI).

### 🪟 Windows (PowerShell)
Falls du `git` installiert hast:
```powershell
git clone https://github.com/t-moselly/opencode-omniroute-pro.git
cd opencode-omniroute-pro
powershell -ExecutionPolicy Bypass -File .\scripts\setup.ps1
```
*(Alternativ: Lade oben die **ZIP-Datei** herunter, entpacke sie auf dem Desktop, öffne PowerShell im entpackten Ordner und führe `powershell -ExecutionPolicy Bypass -File .\scripts\setup.ps1` aus.)*

### 🐧🍎 Linux & macOS (Terminal)
```bash
git clone https://github.com/t-moselly/opencode-omniroute-pro.git
cd opencode-omniroute-pro
chmod +x scripts/setup.sh
./scripts/setup.sh
```

> 🔒 **100 % Sicherheit & Datenschutz:** Dieses Repository enthält keine Passwörter oder API-Schlüssel. Das Installations-Skript erzeugt lokal auf deinem Computer eine geschützte `docker/.env`-Datei (über `.gitignore` ausgeschlossen) und verknüpft OpenCode automatisch mit deiner eigenen lokalen OmniRoute-Instanz.

---

## 📖 Ausführliche Schritt-für-Schritt-Anleitung

Für eine komplette Anleitung von Null bis zum fertigen Multi-Agenten-System (inklusive Einrichtung kostenloser Anbieter, Combos und Fehlerbehebung):

- 📄 **[Deutsche Anleitung als PDF herunterladen](./Anleitung_OpenCode_OmniRoute_DE.pdf)** *(ideal zum Speichern oder Ausdrucken)*
- 🇩🇪 **[Deutsche Anleitung direkt auf GitHub lesen (TUTORIAL_DE.md)](./TUTORIAL_DE.md)**

---

## 📂 Projektstruktur

```text
opencode-omniroute-pro/
├── docker/
│   ├── docker-compose.yml                # Startet OmniRoute + Redis lokal auf 127.0.0.1:20128
│   └── .env.example                      # Saubere Vorlage ohne geheime Schlüssel
├── templates/
│   ├── opencode.template.json            # Automatische OpenCode-v2-Konfiguration & Plugins
│   ├── oh-my-opencode.template.json      # Zuweisung der Spezial-Agenten auf Routing-Combos
│   └── combos.json                       # Empfohlene Fallback-Combos für OmniRoute
├── scripts/
│   ├── setup.ps1                         # Vollautomatischer Installer für Windows
│   └── setup.sh                          # Vollautomatischer Installer für Linux & macOS
├── Anleitung_OpenCode_OmniRoute_DE.pdf   # Vollständiges deutsches Handbuch als PDF
├── TUTORIAL_DE.md                        # Vollständige Schritt-für-Schritt-Anleitung (Deutsch)
├── TUTORIAL_EN.md                        # Step-by-step Tutorial (English)
├── TUTORIAL_AR.md                        # الدليل التعليمي خطوة بخطوة (العربية)
└── LICENSE                               # MIT Open-Source-Lizenz
```

---

## 🌍 Weitere Sprachen | Other Languages

- 🇬🇧 **English Tutorial:** [TUTORIAL_EN.md](./TUTORIAL_EN.md)
- 🇸🇦 **الدليل بالعربية:** [TUTORIAL_AR.md](./TUTORIAL_AR.md)

---

## 📜 Lizenz & Danksagung

Veröffentlicht unter der **[MIT-Lizenz](./LICENSE)**. Besonderer Dank gilt den Entwicklern der integrierten Open-Source-Projekte:
[OmniRoute](https://github.com/diegosouzapw/OmniRoute) · [OpenCode](https://github.com/anomalyco/opencode) · [Oh My OpenAgent](https://github.com/code-yeongyu/oh-my-openagent) · [Superpowers](https://github.com/obra/superpowers) · [GSD-OpenCode](https://github.com/rokicool/gsd-opencode) · [Open Code Review](https://github.com/spencermarx/open-code-review).
