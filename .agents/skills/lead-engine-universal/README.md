# 🚀 Lead Engine Universal — GitHub Deployment Guide

> **Copy this. Set up ChatGPT, Claude, or Gemini. Get an end-to-end autonomous lead engine.**
> No coding. No n8n. No Zapier. Just AI + your skills.

---

## What This Is

A complete autonomous lead generation, outreach, follow-up, and optimization system that runs inside:
- **ChatGPT Projects** (via Tasks for daily autonomous runs)
- **Claude Projects** (via `/schedule` for daily autonomous runs)
- **Gemini** (via Gemini Flow + `.gemini/config/skills/`)

One system. Three platforms. All running the same 7-phase pipeline.

### What You Get
- 📊 50-100 qualified leads per daily loop
- 📧 Personalized multi-channel outreach (email, WhatsApp, LinkedIn, SMS, voice, Instagram, TikTok, Telegram)
- 🔄 Autonomous follow-up sequences (5 touches per channel, no "just checking in")
- 🎧 Built-in customer support handling
- 📈 Self-learning that improves every loop
- 🗂️ Full CRM sync (HubSpot, Salesforce, Pipedrive, or Google Sheets)
- 📅 Daily performance dashboard

---

## Repository Structure

```
lead-engine-universal/
├── SKILL.md                          ← Master orchestrator skill
├── README.md                         ← This file
├── references/
│   ├── mega-prompt.md               ← THE PROMPT (paste into ChatGPT/Claude/Gemini)
│   ├── chatgpt-deploy.md            ← ChatGPT-specific setup
│   ├── claude-deploy.md             ← Claude-specific setup
│   └── gemini-deploy.md             ← Gemini-specific setup
└── examples/
    ├── test-prompt.md               ← Test prompt to validate end-to-end
    └── sample-outputs/              ← Example outputs from each phase
```

---

## Quick Setup — ChatGPT (Lead Engine 2 Project)

### Step 1: Upload Skills (18 files)

Go to **ChatGPT → Lead Engine 2 Project → Add Files**

Upload SKILL.md from each of these (in order):
1. `autoresearch/SKILL.md`
2. `customer-research/SKILL.md`
3. `competitor-profiling/SKILL.md`
4. `lead-dossier/SKILL.md`
5. `lead-research/SKILL.md` *(or create this from plan)*
6. `lead-qualification/SKILL.md` *(or create this from plan)*
7. `lead-magnets/SKILL.md`
8. `marketing-psychology/SKILL.md`
9. `copywriting/SKILL.md`
10. `copy-editing/SKILL.md`
11. `cold-email/SKILL.md`
12. `outbound-engine/SKILL.md`
13. `emails/SKILL.md`
14. `sales-pipeline/SKILL.md`
15. `sales-playbook/SKILL.md`
16. `crm-automation/SKILL.md` *(or create this from plan)*
17. `email-marketing/SKILL.md` *(or create this from plan)*
18. `growth-engine/SKILL.md`

**Also upload** (connector skills, as many as you have):
- `gmail-workflows/SKILL.md`
- `whatsapp-automation/SKILL.md`
- `customer-support/SKILL.md`

> 📌 **ChatGPT limit: 20 files per project.** Prioritize the 18 core pipeline skills. Connector skills go in as extras if slots remain.

### Step 2: Set Project Instructions

In **Lead Engine 2 → Project Instructions**, paste the full content of `references/mega-prompt.md`.

### Step 3: Run First Test

Open a **new chat** in Lead Engine 2 and type:

```
Run the lead engine. My business: [describe your business in 1-2 sentences]. 
Target: [describe your ideal customer]. Start with a dry run first.
```

### Step 4: Set Up Daily Task (Autonomous Mode)

In ChatGPT Tasks → Create New Task:
```
Name: Lead Engine — Daily Loop
Schedule: Every day at 9:00 AM
Prompt: Run the full lead engine pipeline. Find 75 new leads. 
Deploy outreach. Handle any pending follow-ups. 
Generate today's report. Save everything.
```

---

## Quick Setup — Claude AI Project

### Step 1: Create/Open Your Claude Project

Go to Claude → Projects → [Your Lead Engine Project]

### Step 2: Upload Skills to Project Knowledge

Upload the same 18 SKILL.md files as above.

### Step 3: Set Project Instructions

In **Project Instructions**, paste the content of `references/mega-prompt.md`.

### Step 4: Run First Test

Start a new chat in the project:

```
Run the lead engine. My business: [describe]. Target: [describe]. Dry run first.
```

### Step 5: Schedule Daily Autonomous Runs

```
/schedule "Run full lead engine pipeline daily at 9 AM. Find leads, deploy outreach, handle follow-ups, generate report."
```

---

## Quick Setup — Gemini

Skills are loaded automatically from `.gemini/config/skills/` — if you're using Gemini IDE (Antigravity), this skill is already active.

To run:
```
Run the lead engine for [your business]. Start with a dry run.
```

---

## Test Prompt (Validate End-to-End)

Copy this exact prompt to test if everything is working:

```
I want to test the full Lead Engine pipeline end-to-end.

My business: I run a B2B SaaS tool that helps marketing teams automate 
their content calendar and social scheduling. We save teams 10+ hours/week.
Price: $299/month. Target: Marketing managers and heads of content at 
B2B SaaS companies (50-500 employees).

Proof points:
- Helped Acme Corp reduce content production time by 60%
- 200+ teams use us across 15 countries
- 4.8/5 G2 rating

Website: testleadengine.com
Calendly: calendly.com/test/discovery

Please:
1. Run a dry run (Phases 1-4)
2. Show me 5 sample leads you found with full dossiers
3. Show me the outreach copy you'd send to the top 3 hot leads
4. Show me what the dashboard report would look like

Do NOT send anything — dry run only. Show all your work step by step.
```

### Expected Output

✅ **Phase 1:** Optimized ICP with 10+ search queries
✅ **Phase 2:** Customer research synthesis + competitor intel
✅ **Phase 3:** 5 sample leads with company data, contacts, scores, channel data
✅ **Phase 4:** Personalized outreach copy for 3 leads across 3+ channels
✅ **Quality gate:** All copy scored ≥ 80 by autoresearch
✅ **Dashboard:** HTML artifact showing pipeline stats

If any of these are missing → identify which skill is not loaded and re-upload it.

---

## Troubleshooting

| Problem | Solution |
|---------|----------|
| "I don't have access to [skill]" | Re-upload that SKILL.md to the project |
| Generic, unpersonalized output | Make sure business config (Section 2 of mega-prompt) is filled |
| No leads found | Broaden ICP — remove company size constraint, add more industries |
| Copy scores below 80 | Check autoresearch skill is loaded + tell it to iterate more rounds |
| Can't send emails | You need Gmail OAuth or Instantly API key configured |
| Can't send WhatsApp | Need WhatsApp Business API token (free at Meta Business) |
| Dashboard not appearing | Ask: "Create an HTML artifact dashboard for the results" |

---

## Extending the System

The system is designed to be extended. You have 2 open slots in ChatGPT (20 max, 18 used):

**Recommended additions:**
- `seo-ops/SKILL.md` — Organic lead generation amplification
- `content-strategy/SKILL.md` — Content calendar to attract inbound leads
- `ab-testing/SKILL.md` — Real-traffic experiment management
- `revenue-intelligence/SKILL.md` — Deal analytics and revenue forecasting

---

## Architecture Diagram

```
USER BUSINESS CONFIG
         ↓
[Phase 1: autoresearch] → Optimized ICP
         ↓
[Phase 2: customer-research + competitor-profiling] → Market Intelligence
         ↓
[Phase 3: lead-dossier → lead-research → lead-qualification] → Qualified Leads
         ↓
[Phase 4: lead-magnets + marketing-psychology → copywriting → copy-editing] → Production Copy
         ↓
[Phase 5: Multi-Channel Deployment]
  📧 Email (gmail-workflows / outbound-engine)
  📱 WhatsApp (whatsapp-automation)
  💬 SMS (twilio-sms)
  📞 Voice (Vapi)
  🔗 LinkedIn (linkedin-automation)
  📸 Instagram (facebook-ads / Composio)
  🎵 TikTok (tiktok-marketing)
  ✈️ Telegram (telegram-bot)
         ↓
[Phase 6: emails + sales-pipeline + sales-playbook + crm-automation + customer-support]
  → Reply handling, follow-ups, objections, support, CRM sync
         ↓
[Phase 7: email-marketing + growth-engine]
  → Analytics, A/B tests, self-optimization, daily report
         ↓
         ↑ ← ← ← LOOP (every 24 hours) ← ← ← ↑
```

---

## License

MIT — copy, modify, use commercially. Attribution appreciated but not required.

Made with the Antigravity 100x AI Operating System.
