<div align="center">

# 🚀 OpenCode + OmniRoute Multi-Agent Pro Kit

**حوّل OpenCode إلى فريق هندسي متكامل متعدد الوكلاء مع تبديل تلقائي لا ينقطع بين الحصص المجانية**  
*Turn OpenCode v2 into an autonomous Multi-Agent Software Engineering Team powered by self-hosted OmniRoute auto-fallback & token compression — with ZERO hardcoded keys.*

[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](#)
[![OpenCode](https://img.shields.io/badge/OpenCode-v2.x-blue.svg)](https://opencode.ai)
[![OmniRoute](https://img.shields.io/badge/Gateway-OmniRoute%20Docker-orange.svg)](https://github.com/diegosouzapw/OmniRoute)
[![Zero Secrets](https://img.shields.io/badge/Security-Zero%20Hardcoded%20Keys-brightgreen.svg)](#)

**[⬇️ تحميل مباشر ZIP (Download ZIP)](https://github.com/t-moselly/opencode-omniroute-pro/archive/refs/heads/main.zip)** · **[📘 الدليل بالعربية](./TUTORIAL_AR.md)** · **[🇩🇪 Anleitung auf Deutsch](./TUTORIAL_DE.md)** · **[📗 English Tutorial](./TUTORIAL_EN.md)**

</div>

---

## ✨ ماذا يقدّم هذا المشروع؟ | What's Inside?

يجمع هذا المستودع **5 مشاريع مفتوحة المصدر** في حزمة واحدة جاهزة للتنصيب **بأمر واحد فقط**، بدون أي مفاتيح مسرّبة (يتم توليد كل المفاتيح محلياً على جهازك):

1. **[OmniRoute](https://github.com/diegosouzapw/OmniRoute) (عبر Docker):** بوابة ذكاء اصطناعي محلية (`127.0.0.1:20128`) تجمع كل مزوّداتك المجانية (Gemini، Groq، Mistral، OpenRouter، NVIDIA، Ollama Cloud...) في نقطة واحدة مع **تبديل تلقائي (Auto-Fallback)** عند انتهاء أي حصة + **ضغط التوكنز التلقائي** لتوفير الاستهلاك.
2. **[Oh My OpenCode / OpenAgent](https://github.com/code-yeongyu/oh-my-openagent):** يحوّل OpenCode إلى فريق وكلاء متوازٍ يعمل في الخلفية (*Sisyphus, Hephaestus, Oracle, Momus, Librarian, Explore*) مع وضع `ulw` (`ultrawork`).
3. **[Obra Superpowers](https://github.com/obra/superpowers):** منهجية هندسة برمجيات احترافية تلقائية (تحليل المتطلبات ← كتابة خطة دقيقة ← إطلاق وكلاء فرعيين للتنفيذ ← اختبارات TDD ← مراجعة الكود).
4. **[Get-Shit-Done (GSD)](https://github.com/rokicool/gsd-opencode):** نظام بناء المشاريع الكبيرة بدون ضياع السياق عبر **32 وكيلاً متخصّصاً** (`/gsd-new-project`، `/gsd-plan-phase`، `/gsd-execute-phase`).
5. **[Open Code Review (OCR)](https://github.com/spencermarx/open-code-review):** فريق مراجعة كود متعدد الوكلاء يتناقش لاكتشاف الثغرات والأخطاء قبل اعتماد الكود (`/ocr-review`، `/ocr-map`، `ocr dashboard`).

---

## 🏗️ معمارية النظام | Architecture

```mermaid
flowchart TD
    User["المطوّر داخل OpenCode Desktop / CLI"] --> Plugins["منظومة الوكلاء داخل OpenCode v2"]
    Plugins --> OMO["Oh My OpenCode (ulw)"]
    Plugins --> SP["Superpowers (TDD & Subagents)"]
    Plugins --> GSD["GSD (32 Specialized Agents)"]
    Plugins --> OCR["Open Code Review (/ocr-review)"]
    OMO & SP & GSD & OCR --> Gateway["OmniRoute Local Gateway (Docker 127.0.0.1:20128)"]
    Gateway --> P1["Mistral Free (~1B tok/mo)"]
    Gateway --> P2["Google Gemini AI Studio"]
    Gateway --> P3["Groq (~24M tok/mo)"]
    Gateway --> P4["OpenRouter (:free) & NVIDIA & Ollama Cloud"]
```

---

## ⚡ التنصيب السريع بأمر واحد | One-Command Quick Install

### المتطلبات الأساسية (Prerequisites)
1. **[Docker Desktop](https://www.docker.com/products/docker-desktop/)** (يعمل في الخلفية).
2. **[Node.js](https://nodejs.org/)** (الإصدار `22.5` أو أحدث).
3. **[OpenCode](https://opencode.ai/)** (الإصدار `2.x` Desktop أو CLI).

### 🪟 على نظام Windows (PowerShell)
```powershell
git clone https://github.com/t-moselly/opencode-omniroute-pro.git
cd opencode-omniroute-pro
powershell -ExecutionPolicy Bypass -File .\scripts\setup.ps1
```

### 🐧🍎 على نظام Linux / macOS (Terminal)
```bash
git clone https://github.com/t-moselly/opencode-omniroute-pro.git
cd opencode-omniroute-pro
chmod +x scripts/setup.sh
./scripts/setup.sh
```

> 🔒 **الأمان أولاً:** لا يحتوي هذا المستودع على أي مفتاح API أو كلمة مرور. يقوم سكربت التنصيب محلياً على جهازك بإنشاء ملف `docker/.env` (محمي عبر `.gitignore`) وتوليد مفاتيح الربط المحلية تلقائياً بين OpenCode وOmniRoute.

---

## 📖 الشرح التفصيلي خطوة بخطوة | Detailed Tutorials

* **بالعربية (من الصفر حتى الاحتراف):** افتح ملف **[TUTORIAL_AR.md](./TUTORIAL_AR.md)**
* **Auf Deutsch (Von Null bis zum fertigen System):** Öffne **[TUTORIAL_DE.md](./TUTORIAL_DE.md)**
* **In English (Complete Walkthrough):** Open **[TUTORIAL_EN.md](./TUTORIAL_EN.md)**

---

## 📂 هيكل المستودع | Repository Structure

```text
opencode-omniroute-pro/
├── docker/
│   ├── docker-compose.yml             # تشغيل OmniRoute + Redis محلياً على 127.0.0.1
│   └── .env.example                   # قالب إعدادات نظيف بدون أي مفاتيح سرية
├── templates/
│   ├── opencode.template.json         # قالب ربط OpenCode v2 التلقائي مع OmniRoute والإضافات
│   ├── oh-my-opencode.template.json   # توزيع الوكلاء المتعددين على مسارات التوجيه الذكية
│   └── combos.json                    # تعريف باقات التوجيه الاحتياطية المقترحة
├── scripts/
│   ├── setup.ps1                      # المثبّت الأوتوماتيكي الكامل لنظام Windows
│   └── setup.sh                       # المثبّت الأوتوماتيكي الكامل لنظامي Linux و macOS
├── TUTORIAL_AR.md                     # الدليل التعليمي الشامل خطوة بخطوة بالعربية
├── TUTORIAL_EN.md                     # Full step-by-step tutorial in English
└── LICENSE                            # رخصة MIT مفتوحة المصدر
```

---

## 📜 الترخيص والشكر | License & Credits

مرخّص تحت رخصة **[MIT License](./LICENSE)**. كل الشكر لمطوّري المشاريع المفتوحة المصدر التي بُنيت عليها هذه الحزمة:
[OmniRoute](https://github.com/diegosouzapw/OmniRoute) · [OpenCode](https://github.com/anomalyco/opencode) · [Oh My OpenAgent](https://github.com/code-yeongyu/oh-my-openagent) · [Superpowers](https://github.com/obra/superpowers) · [GSD-OpenCode](https://github.com/rokicool/gsd-opencode) · [Open Code Review](https://github.com/spencermarx/open-code-review).
