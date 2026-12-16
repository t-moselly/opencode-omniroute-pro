# 🇩🇪 Vollständige Schritt-für-Schritt-Anleitung (Von Null bis zum fertigen Multi-Agenten-System)

Willkommen zur ausführlichen deutschen Anleitung für das **OpenCode + OmniRoute Multi-Agent Pro Kit**!  
Diese Anleitung führt dich **Schritt für Schritt von ganz vorne** — auch ohne Vorkenntnisse in Docker — bis zum vollständig eingerichteten, autonomen KI-Entwicklungsteam in **OpenCode v2**, das mehrere kostenlose KI-Anbieter automatisch kombiniert, damit dir beim Programmieren nie wieder die Tokens ausgehen.

---

## Inhaltsverzeichnis
1. [Wie funktioniert das System? (Einfach erklärt)](#1-wie-funktioniert-das-system-einfach-erklärt)
2. [Schritt 1: Die 3 benötigten Basis-Programme installieren](#2-schritt-1-die-3-benötigten-basis-programme-installieren)
3. [Schritt 2: Das Projekt herunterladen](#3-schritt-2-das-projekt-herunterladen)
4. [Schritt 3: Automatische Installation mit einem Befehl starten](#4-schritt-3-automatische-installation-mit-einem-befehl-starten)
5. [Schritt 4: Kostenlose KI-Anbieter in OmniRoute verbinden](#5-schritt-4-kostenlose-ki-anbieter-in-omniroute-verbinden)
6. [Schritt 5: OpenCode starten und das Multi-Agenten-Team nutzen](#6-schritt-5-opencode-starten-und-das-multi-agenten-team-nutzen)
7. [Schritt 6 (Optional): Eigene Modell-Ketten (Combos) erstellen](#7-schritt-6-optional-eigene-modell-ketten-combos-erstellen)
8. [Häufige Fragen & Fehlerbehebung (FAQ)](#8-häufige-fragen--fehlerbehebung-faq)

---

## 1. Wie funktioniert das System? (Einfach erklärt)

Beim Programmieren mit kostenlosen KI-Modellen treten normalerweise zwei Probleme auf:
1. **Token-Limits:** Ein einzelner kostenloser Anbieter erreicht schnell sein Tages- oder Minutenlimit, und die Arbeit bricht ab.
2. **Qualitätsverlust in langen Chats:** Wenn ein einziges Modell alles allein in einer riesigen Sitzung erledigt, füllt sich das Kontextfenster und der Code wird fehlerhaft.

**Die Lösung dieses Projekts:**
* **OmniRoute (Lokales KI-Gateway in Docker auf `127.0.0.1:20128`):** Bündelt alle deine kostenlosen KI-Konten hinter einer einzigen lokalen Adresse, komprimiert Prompts automatisch (spart bis zu 15–95 % Tokens) und wechselt **automatisch in Echtzeit zum nächsten Anbieter (Auto-Fallback)**, sobald ein Limit erreicht ist.
* **Multi-Agenten-Team in OpenCode v2:** Das Installationsskript richtet automatisch **4 Open-Source-Erweiterungen** ein (*Oh My OpenCode*, *Obra Superpowers*, *Get-Shit-Done / GSD* und *Open Code Review*). Statt eines einzelnen Modells arbeitet ein ganzes Team aus Spezialisten (Architekt, Programmierer, Code-Reviewer und schneller Codebase-Forscher) parallel zusammen.

> 🔒 **100 % Datenschutz & Sicherheit:** Dieses Repository enthält keinerlei fremde API-Schlüssel oder Passwörter. Alle Zugangsdaten werden während der Installation **ausschließlich lokal auf deinem eigenen Computer** generiert.

---

## 2. Schritt 1: Die 3 benötigten Basis-Programme installieren

Installiere vorab diese drei kostenlosen Programme auf deinem Computer:

### 1. Docker Desktop
* **Download:** https://www.docker.com/products/docker-desktop/
* Installiere Docker Desktop und **starte das Programm**.
* **Wichtig:** Warte kurz, bis unten links in Docker Desktop der Status grün wird (**`Engine running`**). Docker muss im Hintergrund laufen, damit OmniRoute funktioniert.

### 2. Node.js (Version `22.5` oder neuer)
* **Download:** https://nodejs.org/
* Lade das Installationspaket für dein Betriebssystem herunter (empfohlen: aktuelle Version `22.x` oder höher) und führe die Standard-Installation mit allen Häkchen durch.

### 3. OpenCode (Version `2.x` Desktop-App oder CLI)
* **Download:** https://opencode.ai/
* Installiere die OpenCode Desktop-App (oder das CLI-Tool) und starte sie einmal kurz, damit der Standard-Konfigurationsordner angelegt wird. Schließe OpenCode danach wieder für die Installation.

---

## 3. Schritt 2: Das Projekt herunterladen

Du kannst das Projekt entweder **ganz ohne Git direkt als ZIP-Datei** herunterladen oder mit `git clone` klonen:

### Variante A: Direkter ZIP-Download (Am einfachsten — kein Git nötig)
1. Klicke auf diesen Direktlink, um das Projekt als ZIP-Datei herunterzuladen:  
   👉 **https://github.com/t-moselly/opencode-omniroute-pro/archive/refs/heads/main.zip**
2. Klicke mit der rechten Maustaste auf die heruntergeladene ZIP-Datei und wähle **„Alle extrahieren…“** (bzw. Entpacken), z. B. auf deinen Desktop.
3. Öffne den entpackten Ordner `opencode-omniroute-pro-main`.

### Variante B: Per Git (falls Git installiert ist)
```bash
git clone https://github.com/t-moselly/opencode-omniroute-pro.git
cd opencode-omniroute-pro
```

---

## 4. Schritt 3: Automatische Installation mit einem Befehl starten

### 🪟 Unter Windows (Schritt für Schritt)
1. Öffne das Windows-Startmenü, tippe **`PowerShell`** ein und öffne **Windows PowerShell**.
2. Wechsle in den Projektordner (passe den Pfad an, falls du die ZIP-Datei woanders entpackt hast):
   ```powershell
   cd "$HOME\Desktop\opencode-omniroute-pro-main"
   ```
   *(Falls du per `git clone` heruntergeladen hast, heißt der Ordner `opencode-omniroute-pro` statt `opencode-omniroute-pro-main`).*
3. Starte das automatische Installationsskript mit diesem Befehl:
   ```powershell
   powershell -ExecutionPolicy Bypass -File .\scripts\setup.ps1
   ```

### 🍎🐧 Unter macOS oder Linux (Terminal)
1. Öffne das **Terminal** und wechsle in den Projektordner:
   ```bash
   cd ~/Downloads/opencode-omniroute-pro-main
   ```
2. Mache das Skript ausführbar und starte es:
   ```bash
   chmod +x scripts/setup.sh
   ./scripts/setup.sh
   ```

---

### Was während der Installation passiert:
1. **Passwort-Abfrage:** Das Skript fragt dich nach einem Passwort für dein lokales OmniRoute-Dashboard (mindestens 8 Zeichen).  
   *Tipp:* Drücke einfach die **`Enter`-Taste**, dann generiert das Skript automatisch ein sicheres Passwort für dich!
2. **Docker-Start:** Es lädt automatisch die offiziellen Container `omniroute` und `omniroute-redis` herunter und startet sie lokal auf `127.0.0.1:20128`.
3. **Automatische Verknüpfung:** Es erzeugt lokal einen privaten API-Key (inklusive aktivierter Token-Komprimierung) sowie ein Lese-Token für den Live-Modellkatalog.
4. **Multi-Agenten-Installation:** Es installiert *Superpowers*, *GSD (32 Spezial-Agenten)*, *Open Code Review* und *Oh My OpenCode* direkt in deinen OpenCode-Konfigurationsordner (`~/.config/opencode`).
5. **Fertig-Meldung:** Am Ende zeigt dir das Terminal eine grüne Zusammenfassung mit deinem **Dashboard-Passwort** — **bitte notiere oder speichere dir dieses Passwort!**

---

## 5. Schritt 4: Kostenlose KI-Anbieter in OmniRoute verbinden

Damit OmniRoute Anfragen beantworten und automatisch zwischen Modellen wechseln kann, verbindest du nun deine kostenlosen KI-Konten:

1. Öffne deinen Browser und rufe diese lokale Adresse auf:  
   👉 **http://127.0.0.1:20128**
2. Gib das **Passwort** aus Schritt 3 ein und klicke auf **Weiter / Login**.
3. Klicke links im Menü auf **Providers** und dann oben rechts auf **+ Add Provider**.
4. Verbinde **mindestens 2 bis 3** der folgenden kostenlosen Anbieter (je mehr du verbindest, desto größer ist dein gemeinsamer kostenloser Token-Pool!):

| Anbieter in OmniRoute | Empfohlen für | Wo bekomme ich den kostenlosen API-Key? | Wichtiger Hinweis beim Hinzufügen |
| :--- | :--- | :--- | :--- |
| **Mistral** | Starker Code (`Codestral`, `Devstral`, `Mistral Large`) — riesiges Gratis-Kontingent (~1 Mrd. Tokens/Monat). | https://console.mistral.ai/api-keys | API-Key einfügen & auf **Connect** klicken |
| **Gemini** | Großes Kontextfenster & schnelle Antworten (`Gemini Flash / Pro`). | https://aistudio.google.com/apikey | API-Key einfügen & auf **Connect** klicken |
| **Groq** | Extrem schnelle Antworten (~24 Mio. Tokens/Monat gratis) — perfekt für Such-Subagenten. | https://console.groq.com/keys | API-Key einfügen & auf **Connect** klicken |
| **OpenRouter** | Dutzende kostenlose `:free`-Modelle (z. B. `Nemotron 550B`, `Particle-1`). | https://openrouter.ai/settings/keys | Häkchen bei **`Import free models only`** setzen! |
| **NVIDIA** | Kostenloses Startguthaben für sehr große Modelle. | https://build.nvidia.com | Häkchen bei **`Import free models only`** setzen! |
| **Ollama Cloud / Lokal** | Top-Coding-Modelle wie `kimi-k2.7-code` oder `deepseek-v4`. | https://ollama.com | API-Key einfügen & auf **Connect** klicken |

> 💡 **Tipp für OpenRouter:** Aktiviere zusätzlich einmalig in deinen OpenRouter-Datenschutzeinstellungen unter `https://openrouter.ai/settings/privacy` die Option für kostenlose Endpunkte (*Allow free endpoints*), damit alle `:free`-Modelle problemlos antworten.

> 🔄 **Automatische Synchronisation:** Du musst in OpenCode **nichts manuell eintragen**! Jeder aktive Anbieter in OmniRoute erscheint innerhalb von **60 Sekunden automatisch** in der Modellauswahl von OpenCode (und deaktivierte Anbieter verschwinden automatisch wieder).

---

## 6. Schritt 5: OpenCode starten und das Multi-Agenten-Team nutzen

1. Öffne jetzt die **OpenCode**-App (oder starte sie neu, falls sie noch offen war) und wähle deinen Projektordner aus.
2. Unten in der Modellauswahl ist standardmäßig bereits **`OmniRoute / auto/coding:free`** (automatischer Wechsel zwischen deinen besten kostenlosen Coding-Modellen) voreingestellt. Du kannst dort jederzeit auch jedes einzelne Modell direkt auswählen.

So nutzt du nun die volle Stärke deines neuen Multi-Agenten-Systems:

---

### 🔥 Modus 1: Das autonome Parallel-Team mit `ulw` (Oh My OpenCode)
Schreibe einfach das Schlüsselwort **`ulw`** (kurz für `ultrawork`) an den Anfang deiner Aufgabe:

```text
ulw Erstelle ein komplettes Login- und Registrierungssystem mit JWT-Authentifizierung, Eingabevalidierung, Fehlerbehandlung und Unit-Tests.
```

**Was passiert jetzt automatisch?**
* Der Teamleiter-Agent (*Sisyphus*) analysiert zuerst dein gesamtes Projekt.
* Er startet **parallel im Hintergrund** spezialisierte Subagenten:
  * **Architektur & Logik (*Oracle / Plan*):** Entwirft die saubere Struktur.
  * **Code-Umsetzung (*Hephaestus / Builder*):** Schreibt den produktionsreifen Code.
  * **Recherche (*Explore / Librarian*):** Durchsucht blitzschnell Dateien und Dokumentationen.
* Das Team prüft Fehler selbstständig und hört erst auf, wenn alles sauber kompiliert und getestet ist!

---

### 🧠 Modus 2: Automatische Software-Engineering-Methodik (Superpowers)
Diese Erweiterung ist **automatisch im Hintergrund aktiv**. Wenn du ein neues Feature anforderst, stürzt sich der Agent nicht blind in unüberlegten Code, sondern:
1. Stellt dir zuerst kurze, präzise Rückfragen zum gewünschten Verhalten (*Brainstorming*).
2. Erstellt einen klaren Umsetzungsplan (*Writing Plans*).
3. Startet für jede Teilaufgabe einen frischen Subagenten mit Test-Driven Development (*TDD*) und interner Qualitätsprüfung.

---

### 🏗️ Modus 3: Große Projekte strukturiert bauen mit 32 Spezial-Agenten (GSD)
Für größere Anwendungen kannst du direkt im OpenCode-Chat die `/gsd-`-Befehle eingeben:
* `/gsd-new-project` — Startet den interaktiven Projekt-Assistenten und erstellt Spezifikation + Roadmap.
* `/gsd-plan-phase 1` — Lässt Recherche- und Planungs-Agenten Phase 1 im Detail vorbereiten.
* `/gsd-execute-phase 1` — Führt Phase 1 über spezialisierte Ausführungs- und Prüf-Agenten aus.
* `/gsd-help` — Zeigt eine Übersicht aller verfügbaren GSD-Befehle.

---

### 🛡️ Modus 4: Mehrstufiges Multi-Agenten Code-Review (Open Code Review)
Bevor du wichtigen Code abschließt oder veröffentlichst, tippe im OpenCode-Chat:
* `/ocr-review` — Startet mehrere unabhängige Reviewer-Agenten (z. B. Fokus auf Sicherheit, Architektur, Clean Code), die deinen Code prüfen, **untereinander über gefundene Schwachstellen diskutieren** und dir am Ende eine priorisierte Zusammenfassung liefern!
* `/ocr-map` — Erstellt eine übersichtliche Architektur-Karte bei großen Änderungen.
* Alternativ kannst du im Terminal `ocr dashboard` eingeben, um das grafische Review-Dashboard im Browser zu öffnen.

---

## 7. Schritt 6 (Optional): Eigene Modell-Ketten (Combos) erstellen

Wenn du selbst exakt festlegen möchtest, in welcher Reihenfolge OmniRoute deine Lieblingsmodelle nutzt:
1. Öffne **http://127.0.0.1:20128/dashboard/combos** und klicke auf **+ Create Combo**.
2. Vergib einen Namen (z. B. `mein-profi-team`) und wähle als Strategie **`Priority`**.
3. Füge deine stärksten verbundenen Modelle in deiner Wunsch-Reihenfolge hinzu (z. B. Platz 1: `Mistral Codestral` → Platz 2: `Gemini Pro` → Platz 3: `OpenRouter Nemotron 550B` → Platz 4: `Groq`).
4. Speichere die Combo — nach spätestens 60 Sekunden steht **`omniroute/mein-profi-team`** direkt in OpenCode zur Auswahl bereit!

---

## 8. Häufige Fragen & Fehlerbehebung (FAQ)

### ❓ Nach einem PC-Neustart antworten die Modelle in OpenCode nicht?
Prüfe kurz, ob **Docker Desktop** gestartet ist. Sobald Docker Desktop läuft, starten die Container `omniroute` und `omniroute-redis` vollautomatisch im Hintergrund (`restart: unless-stopped`).

### ❓ Wie kann ich mein OmniRoute-Passwort später ändern?
Öffne im Browser **http://127.0.0.1:20128/dashboard/settings/security** und ändere das Passwort dort direkt in der Oberfläche. *(Hinweis: Die Variable `INITIAL_PASSWORD` in der Datei `docker/.env` wird nur beim allerersten Start zum Anlegen der Datenbank verwendet).*

### ❓ Bei OpenRouter werden auch kostenpflichtige Modelle angezeigt — wie verhindere ich das?
Öffne in OmniRoute **Providers**, bearbeite deine OpenRouter-Verbindung, aktiviere **`Import free models only`** und klicke auf **Sync Models**. Danach werden ausschließlich kostenlose `:free`-Modelle importiert.

### ❓ Wie starte oder stoppe ich OmniRoute manuell über das Terminal?
Führe im Projektordner aus:
```bash
# Neu starten:
docker compose -f docker/docker-compose.yml restart

# Stoppen:
docker compose -f docker/docker-compose.yml stop

# Wieder starten:
docker compose -f docker/docker-compose.yml start
```
