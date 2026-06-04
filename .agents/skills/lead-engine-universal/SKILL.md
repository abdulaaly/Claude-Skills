---
name: lead-engine-universal
description: >-
  Universal end-to-end autonomous lead engine that orchestrates 18+ pipeline skills
  across a 7-phase loop: Intelligence → Research → Lead Discovery → Content Engine →
  Multi-Channel Outreach → Follow-Up & Support → Optimization. Works for any business
  selling software, services, products, freelancing, or job hunting. Runs natively in
  ChatGPT Projects (Tasks), Claude Projects (/schedule), and Gemini (Flow). Delivers
  50-100 qualified leads per loop with multi-channel outreach, autonomous follow-up,
  customer support, CRM sync, and self-learning optimization.
also_useful_for:
  - lead-generation
  - outreach
  - sales-automation
  - crm-automation
  - growth-engine
  - universal-engine
category: sales
subcategory: lead-engine
tags: '[lead-gen, outreach, autonomous, multi-channel, crm, end-to-end, universal]'
priority: P0
risk: safe
---

# 🚀 Universal Lead Engine — Master Orchestrator

> **The Universal Engine.** One skill to rule them all. Orchestrates 18+ pipeline skills into a fully autonomous, end-to-end lead generation, outreach, follow-up, and optimization system. Works for leads, clients, job hunting, SaaS users, or any business goal.

---

## Overview

This is the **MASTER ORCHESTRATOR** skill. It does not replace the individual skills — it supervises, chains, and coordinates them in the correct sequence across all 7 phases of the lead engine pipeline.

**What it does:**
- Reads your business configuration once
- Chains all 18 skills in the correct order
- Runs a complete pipeline loop autonomously every 24 hours
- Handles all replies, objections, support tickets, and follow-ups
- Syncs everything to your CRM
- Optimizes itself after every loop
- Reports daily with actionable insights

**Universal use cases:**
| Goal | How the Engine Adapts |
|------|----------------------|
| B2B Lead Generation | Full 7-phase pipeline, multi-channel outreach |
| Job Hunting | ICP = "companies hiring for X role", outreach = personalized pitch |
| SaaS User Acquisition | ICP = target user segment, outreach = trial/demo invite |
| Product Launch | ICP = early adopters, outreach = beta invite + feedback |
| Freelance Client Search | ICP = businesses needing your service, outreach = portfolio-led |
| Talent Acquisition | ICP = potential hires, outreach = opportunity pitch |

---

## Dependencies

This skill **requires** the following skills to be loaded in the same project:

### 18 Core Pipeline Skills
| # | Skill | Phase | Purpose |
|---|-------|-------|---------|
| 1 | `autoresearch` | 1, 4 | ICP optimization, copy scoring (Karpathy method) |
| 2 | `customer-research` | 2 | VOC mining, persona generation |
| 3 | `competitor-profiling` | 2 | Competitive intelligence, gap analysis |
| 4 | `lead-dossier` | 3 | Multi-source lead finding + enrichment |
| 5 | `lead-research` | 3 | Company intel, decision-maker finding |
| 6 | `lead-qualification` | 3 | BANT/MEDDIC scoring, priority routing |
| 7 | `lead-magnets` | 4 | Gated content creation for lead capture |
| 8 | `marketing-psychology` | 4 | Psychological triggers for conversion |
| 9 | `copywriting` | 4 | Multi-channel outreach copy |
| 10 | `copy-editing` | 4 | 7-sweep quality polish |
| 11 | `cold-email` | 5 | Cold outreach sequences |
| 12 | `outbound-engine` | 5 | Expert panel scoring to 90+, Instantly integration |
| 13 | `emails` | 6 | Nurture/lifecycle/follow-up sequences |
| 14 | `sales-pipeline` | 6 | Intent monitoring, suppression, routing |
| 15 | `sales-playbook` | 6 | Objection handling, deal progression |
| 16 | `crm-automation` | 6 | CRM sync across HubSpot/Salesforce/Pipedrive |
| 17 | `email-marketing` | 7 | Analytics, A/B testing, deliverability |
| 18 | `growth-engine` | 7 | Self-learning experiment framework |

### Connector Skills (add as many as available)
| Skill | Channel |
|-------|---------|
| `gmail-workflows` | Email |
| `whatsapp-automation` | WhatsApp |
| `twilio-sms` | SMS + Voice |
| `linkedin-automation` | LinkedIn |
| `telegram-bot` | Telegram |
| `tiktok-marketing` | TikTok |
| `facebook-ads` | Facebook/Meta/Messenger |
| `webhook-automation` | Events/Triggers |
| `customer-support` | Support |
| `sheets-automation` | Google Sheets CRM |

---

## Quick Start

### Step 1 — Configure Your Business (REQUIRED on first run)

Fill in your business details when prompted. The engine asks you these questions:

```
BUSINESS_NAME: [Your name / company]
BUSINESS_DESCRIPTION: [What you do in 1-2 sentences]
SERVICE_OFFERING: [Your primary service/product/offer]
PRIMARY_OFFER: [Free trial / audit / demo / portfolio / application]
PRICING_RANGE: [Price range or "custom"]
PROOF_POINTS: [2-3 key results / case studies]
WEBSITE_URL: [Your website, portfolio, or LinkedIn]
CALENDLY_URL: [Your booking link or email]

TARGET_ICP:
  TITLES: [VP Marketing, CMO, Hiring Manager, etc.]
  INDUSTRIES: [SaaS, E-commerce, Agency, etc.]
  COMPANY_SIZE: [1-10, 11-50, 51-200, etc.]
  LOCATIONS: [US, UK, Remote-first, etc.]
  ANTI_ICP: [Who to EXCLUDE]

CRM_PLATFORM: [HubSpot / Salesforce / Pipedrive / Google Sheets]
EMAIL_PLATFORM: [Gmail / Instantly / Both]
```

### Step 2 — Run Your First Loop

Say one of these to the AI:

```
"Run the lead engine"
"Start the lead engine pipeline"
"Find me 50 leads and contact them"
"Run a dry run first, then deploy"
```

### Step 3 — Enable Autonomous Mode

**ChatGPT:** Set up a Task with the mega-prompt on 24-hour schedule
**Claude:** Use `/schedule` command with the mega-prompt
**Gemini:** Configure via Gemini Flow + cron trigger

---

## Workflow — The 7-Phase Pipeline

### Phase 1: Intelligence Gathering
**Skill:** `autoresearch`
**Trigger:** Daily schedule / Manual / Webhook
**Skip if:** ICP optimized < 7 days ago AND no performance drop

```
EXECUTE autoresearch skill:
1. Generate 10 ICP variants (industry × role × company-size combinations)
2. Score each with 5-expert panel (CMO, Skeptical Founder, CRO, Copywriter, CEO)
3. Evolve top 3 through 2 more rounds
4. Output: winning ICP + 10+ search queries + trigger events to watch
5. Save to lead_engine_data/icp/current_icp.json
```

**Output:** Optimized ICP document with targeting parameters and search queries.

---

### Phase 2: Customer & Competitor Research
**Skills:** `customer-research`, `competitor-profiling`
**Skip if:** Research < 14 days old AND no major market shift

```
PARALLEL EXECUTION:

TRACK A — customer-research skill:
1. Digital Watering Hole Research (Reddit, G2, Capterra, LinkedIn, YouTube)
2. Extract pain points, trigger events, exact vocabulary, emotional triggers
3. Build 2-3 buyer personas with psychographic details
4. Create VOC (Voice of Customer) quote bank organized by theme

TRACK B — competitor-profiling skill:
1. Quick-scan top 3-5 competitors
2. Extract positioning, pricing, messaging themes, SEO strength, weaknesses
3. Create competitive intelligence matrix
4. Identify positioning gaps to exploit
5. Document competitor response templates (for objection handling)
```

**Output:** Research synthesis → saved to `lead_engine_data/research/`

---

### Phase 3: Lead Discovery + Enrichment + Scoring
**Skills:** `lead-dossier`, `lead-research`, `lead-qualification`
**Target:** 75-100 raw leads → 50-75 qualified per loop

```
STEP 1 — lead-dossier skill (Multi-Source Finding):
Sources: Google Maps, SerpAPI/Brave, LinkedIn, Instagram, YouTube,
         Industry directories, RB2B visitor ID, CRM inbound, Webhooks
Extract per lead: company, website, industry, size, all contact channels

STEP 2 — lead-research skill (Enrichment):
Per lead: website analysis, email verification cascade, company news/funding,
          decision-maker finding, pain point mapping, fit score (1-10)

STEP 3 — lead-qualification skill (BANT + MEDDIC Scoring):
- 🔥 HOT (80-100): Full multi-channel outreach
- 🟡 WARM (50-79): Email + 2 secondary channels
- 🔵 NURTURE (<50): Template email + drip sequence
- ❌ DISQUALIFY (<20): Archive, do not contact

STEP 4 — Deduplication & 5-Layer Suppression:
1. CRM existing contact check
2. Active deal/opportunity check
3. Recent outreach check (< 30 days)
4. Opt-out/unsubscribe check
5. Competitor/agency detection
```

**Output:** Qualified lead database → `lead_engine_data/leads/loop_{N}/`

---

### Phase 4: Content Engine
**Skills:** `lead-magnets`, `marketing-psychology`, `copywriting`, `copy-editing`, `autoresearch`

```
STEP 1 — lead-magnets skill: Select + create 1-2 gated lead magnets
STEP 2 — marketing-psychology skill: Apply 7 psychological triggers to ALL copy
STEP 3 — copywriting + cold-email skills: Write per channel per priority tier:

  🔥 HOT LEADS — Full Multi-Channel Copy:
    📧 Email: 3-5 sequence (Observation → Problem → Proof → Ask)
    📱 WhatsApp: 2-3 message sequence
    💬 SMS: 1-2 ultra-brief texts
    📞 Voice: 30-second Vapi-ready script
    🔗 LinkedIn: Connection request + 2 follow-up messages
    📸 Instagram DM: 2 messages (react to content first)
    🎵 TikTok DM: 1 casual message referencing their content
    ✈️ Telegram: 1-2 direct value messages
    💬 Messenger: 1-2 messages with quick-reply buttons

  🟡 WARM LEADS — Personalized Template:
    Email: 3-email sequence + top 2 available channels

  🔵 NURTURE LEADS — 7-Email Drip:
    Day 0: Welcome + value resource
    Day 3: Industry insight
    Day 7: Case study
    Day 14: New pain angle
    Day 21: Social proof
    Day 30: Re-engagement offer
    Day 45: Final value-add before archive

STEP 4 — copy-editing + autoresearch: 7-sweep polish + expert panel scoring
Quality gate: All copy MUST score ≥ 80 before deployment (target 85+)
```

**Output:** Production-ready copy per lead per channel → `lead_engine_data/content/loop_{N}/`

---

### Phase 5: Multi-Channel Outreach Deployment
**Skills:** `cold-email`, `outbound-engine`, `gmail-workflows`, `whatsapp-automation`, `twilio-sms`, `linkedin-automation`, `telegram-bot`, `tiktok-marketing`, `facebook-ads`

```
CHANNEL DETECTION PER LEAD:
  IF lead.email          → add "email"
  IF lead.phone          → add "sms", "voice"
  IF lead.whatsapp       → add "whatsapp"
  IF lead.linkedin_url   → add "linkedin"
  IF lead.instagram      → add "instagram"
  IF lead.tiktok         → add "tiktok"
  IF lead.telegram       → add "telegram"
  IF lead.facebook       → add "messenger"

PRIORITY-BASED SELECTION:
  HOT:    → ALL available channels
  WARM:   → TOP 3 available channels (email + 2 best)
  NURTURE → Email only (drip sequence)

TIMING ORCHESTRATION:
  Hour 0:   Email (highest deliverability)
  Hour 2:   LinkedIn engagement
  Hour 4:   WhatsApp/SMS (if no email open)
  Next day: Voice call (if no engagement)
  Hour 24:  Social DMs (Instagram, TikTok, Telegram)

COMPLIANCE (non-negotiable):
  - Include opt-out in EVERY message
  - Respect quiet hours (9AM-9PM recipient timezone)
  - Never exceed 15 total touchpoints per lead across all channels
  - GDPR / CAN-SPAM / TCPA / CASL compliant
```

**Output:** Deployment log per channel per lead → `lead_engine_data/outreach/loop_{N}/`

---

### Phase 6: Follow-Up Engine + Customer Support
**Skills:** `emails`, `sales-pipeline`, `sales-playbook`, `crm-automation`, `customer-support`

```
REPLY INTENT CLASSIFICATION (any channel):
  ✅ INTERESTED  → Send booking link + pre-call brief + CRM deal creation
  ❌ OBJECTION   → Classify type → Value response → Max 2 handling attempts
  ⏰ NOT NOW     → Acknowledge → Schedule 30/60/90-day re-engagement
  🚫 UNSUBSCRIBE → IMMEDIATELY suppress all channels + confirm + never contact again
  ❓ QUESTION    → Route to customer-support skill → answer in < 5 minutes
  🎧 SUPPORT     → Triage → AI response → Escalate if critical

FOLLOW-UP RULES:
  - Max 5 follow-ups per lead per channel
  - Gaps: 3 days → 5 days → 7 days → 14 days → 30 days
  - NEVER "just checking in" — always add new value:
    FU1: Different angle on same pain point
    FU2: Relevant case study or social proof
    FU3: Industry insight or resource
    FU4: New offer or hook
    FU5: Breakup email (respectful close)

DEAD DEAL RESURRECTION (sales-pipeline — run weekly):
  1. Time decay: Re-engage after 90 days with new angle
  2. POC expansion: Find different contact at same company
  3. Champion tracking: Monitor if contact changed roles/companies

CRM SYNC (crm-automation — every interaction):
  - Create/update contact with all data
  - Track deal stages: New → Contacted → Replied → Meeting → Proposal → Won/Lost
  - Automated stage-based actions
  - Log all touchpoints with full audit trail
```

---

### Phase 7: Analytics, Optimization & Self-Learning
**Skills:** `email-marketing`, `growth-engine`

```
PERFORMANCE TRACKING (all channels):
  Benchmarks: 30%+ open, 3%+ reply, 0.5%+ meeting book rate

A/B EXPERIMENTS (growth-engine):
  - Subject line variants (test 5+ per loop)
  - CTA variants (interest vs meeting vs resource)
  - Send time optimization (3 time slots)
  - Channel mix optimization
  - Personalization depth (light / deep / hyper)
  - Message length variants
  Statistical requirements: n≥30, p<0.05, 15% min lift

SELF-OPTIMIZATION after each loop:
  1. ICP refinement: Update targeting based on conversion patterns
  2. Content: Promote winners, archive underperformers
  3. Channel mix: Increase volume on high performers
  4. Scoring: Adjust BANT weights based on conversion data
  5. Trigger prospecting: Auto-add buying-signal leads

DAILY REPORT:
  - Leads found / qualified / contacted / replied / meetings
  - Channel performance breakdown
  - Pipeline status
  - AI recommendations (top 3)
  - Next actions
  - Delivered via: artifact dashboard + email + Telegram/Slack
```

---

## Trigger System

### Manual Commands
| Say | Action |
|-----|--------|
| `"run lead engine"` | Full 7-phase pipeline |
| `"find leads for [query]"` | Phase 3 only |
| `"send outreach to [lead]"` | Phase 5 for specific lead |
| `"follow up on [deal]"` | Phase 6 for specific deal |
| `"report"` | Phase 7 reporting only |
| `"optimize"` | Phase 7 optimization only |
| `"dry run"` | Phases 1-4 with sample output, no sends |
| `"resurrect dead deals"` | Dead deal revival |

### Scheduled Triggers (configure once)
```yaml
daily_pipeline:    "0 9 * * *"    # 9 AM daily — full pipeline
follow_up_check:   "0 */4 * * *"  # Every 4 hours — check due follow-ups
reply_monitor:     "0 * * * *"    # Every hour — check new replies
dead_deal_check:   "0 10 * * 1"  # Monday 10 AM — resurrect dead deals
trigger_prospect:  "0 8 * * *"    # 8 AM daily — buying signals
```

### Event Triggers (via webhooks)
- New form submission → enrich + qualify + route immediately
- New website visitor (RB2B) → score + suppress + route
- New reply received → classify intent + respond < 5 min
- Meeting booked → confirmation + prep briefing
- Support ticket → route to customer support

---

## Platform Deployment

### ChatGPT Project Setup

**Files to upload (18 max):**
Upload SKILL.md from each of the 18 core pipeline skills above.

**Task Configuration:**
```
Task Name: "Lead Engine — Daily Loop"
Schedule: Every 24 hours at 9:00 AM
Instructions: [Paste the MEGA-PROMPT from references/mega-prompt.md]
```

**First run sequence:**
1. Paste MEGA-PROMPT into a new chat in "Lead Engine 2" project
2. Fill in Section 2 (Business Configuration) when prompted
3. Run dry-run: `"run dry run first"`
4. Review 10 sample leads + proposed outreach
5. Approve: `"looks good, deploy"`
6. Set up Task for daily autonomous runs

### Claude Project Setup

1. Upload all 18 SKILL.md files to Claude Project Knowledge
2. Paste MEGA-PROMPT as custom project instructions
3. Use `/schedule` to set daily execution
4. Claude creates live HTML artifacts as dashboard UI

### Gemini Setup

1. Skills auto-loaded from `.gemini/config/skills/`
2. This skill is already active in Gemini IDE
3. Use `gemini-flow` for parallel swarm orchestration
4. Puppeteer MCP handles browser automation for scraping

---

## Rate Limiting

| Channel | Limit | Notes |
|---------|-------|-------|
| Email (Gmail) | 50/day per account | Stagger sends |
| Email (Instantly) | Based on warmup score | Requires score ≥ 80 |
| WhatsApp Business | 1000/day (tier 1) | Pre-approved templates only |
| SMS (Twilio) | 5/day per recipient | Respect quiet hours |
| LinkedIn | 100 connections/day, 25 InMails/day | |
| Voice | 1 attempt/lead/day | Business hours only |
| Telegram | 30 messages/second | |
| Instagram DM | 50/day | |
| TikTok DM | 20/day | |

---

## Common Mistakes

1. **Skipping the dry run** — Always run dry-run on first loop. The system will output 10 sample leads with proposed outreach for your review BEFORE any actual sends. Never skip this step.

2. **Not filling Section 2** — The entire pipeline is personalized from your business configuration. If you leave placeholders like `[YOUR BUSINESS NAME]`, every output will be generic and score below 80.

3. **Running without suppression** — The 5-layer suppression in Phase 3 prevents you from contacting existing clients, recent opt-outs, and competitors. If you bypass it, you risk compliance violations and reputation damage.

4. **Expecting full automation with zero connectors** — Without API keys for at least email, the system can generate leads and copy but cannot deploy. Set up at minimum Gmail OAuth or Instantly API before enabling autonomous mode.

5. **Ignoring the Phase 7 report** — The daily report contains AI recommendations that improve every loop. Review the top 3 recommendations each day and implement them within 48 hours for compounding improvement.
