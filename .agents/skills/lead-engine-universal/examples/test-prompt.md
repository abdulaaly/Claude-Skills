# End-to-End Test Prompt — Lead Engine Universal

## Test Prompt (Copy Exactly)

Paste this into a **new chat** in your ChatGPT/Claude Lead Engine project:

---

```
I want to test the full Lead Engine pipeline end-to-end.

MY BUSINESS CONFIGURATION:
- BUSINESS_NAME: TestCo AI
- BUSINESS_DESCRIPTION: We help B2B SaaS marketing teams automate their 
  content calendar, social scheduling, and performance reporting. 
  Teams save 10-15 hours per week.
- SERVICE_OFFERING: AI-powered content operations platform
- PRIMARY_OFFER: Free 14-day trial (no credit card)
- PRICING_RANGE: $299-$999/month depending on team size
- PROOF_POINTS: 
  1. Acme Corp reduced content production time by 60% in 30 days
  2. 200+ teams across 15 countries use us
  3. 4.8/5 rating on G2 with 180+ reviews
- WEBSITE_URL: testco.ai
- CALENDLY_URL: calendly.com/testco/demo

TARGET_ICP:
- TITLES: Head of Content, VP Marketing, Content Marketing Manager, CMO
- INDUSTRIES: B2B SaaS, Fintech, HR Tech, Marketing Agencies
- COMPANY_SIZE: 50-500 employees
- LOCATIONS: United States, United Kingdom, Canada
- REVENUE_FLOOR: $1M+ ARR
- ANTI_ICP: Competitors, 1-person companies, pure e-commerce, government

GOAL_TYPE: LEADS
CRM_PLATFORM: Google Sheets (no API key needed for test)
EMAIL_PLATFORM: Gmail

CONNECTORS_AVAILABLE:
- EMAIL: Gmail (simulate — do not actually send)
- All others: Simulate — show what you WOULD do

Please execute:

1. PHASE 1: Run autoresearch skill to optimize ICP
   - Show me the top ICP variant with search queries

2. PHASE 2: Run customer-research + competitor-profiling
   - Show me 3 key pain points you discovered  
   - Show me 2 competitor weaknesses we can exploit

3. PHASE 3: Find 10 sample leads using the lead-dossier skill
   - Show 5 leads with full data (company, contact, score, available channels)
   - Classify each as HOT/WARM/NURTURE

4. PHASE 4: For the top 3 HOT leads, generate outreach copy:
   - Full 3-email sequence per lead
   - WhatsApp opening message per lead
   - LinkedIn connection note per lead
   - Score all copy with autoresearch (must show score ≥ 80)

5. Show what PHASE 5 deployment would look like:
   - Which channels per lead
   - Timing sequence
   - (Simulate only — do NOT send anything)

6. Generate a PHASE 7 DASHBOARD ARTIFACT:
   - Create an HTML artifact showing the expected dashboard
   - Include: leads found, pipeline distribution, channel performance estimates,
     top 3 AI recommendations for next loop

Show ALL your work step by step. Show which skill you're using at each step.
This is a DRY RUN — simulate only, do not send any actual outreach.
```

---

## What to Look For (Validation Checklist)

### Phase 1 ✅
- [ ] 10 ICP variants generated and scored
- [ ] Winning ICP with ≥ 10 search queries
- [ ] Trigger events identified (funding, hiring, etc.)

### Phase 2 ✅
- [ ] Reddit/G2/Capterra research conducted
- [ ] 3+ pain points with VOC language (exact quotes)
- [ ] Competitor weaknesses with positioning angles
- [ ] Competitive intelligence matrix

### Phase 3 ✅
- [ ] 10 leads found (with company + contact data)
- [ ] Each lead has: company info, contact name/email, available channels
- [ ] BANT scores shown
- [ ] HOT/WARM/NURTURE classification

### Phase 4 ✅
- [ ] 3-email sequences for each HOT lead (personalized, not generic)
- [ ] WhatsApp messages
- [ ] LinkedIn connection notes (< 300 chars)
- [ ] ALL copy scored ≥ 80 by autoresearch (see score shown)
- [ ] VOC language from Phase 2 used in copy

### Phase 5 ✅
- [ ] Channel detection per lead (based on what contact data is available)
- [ ] Timing orchestration shown
- [ ] Priority routing applied

### Phase 7 Dashboard ✅
- [ ] HTML artifact created and visible
- [ ] Shows pipeline numbers
- [ ] Channel performance section
- [ ] AI recommendations
- [ ] Next actions

---

## Scoring Your Results

| Score | What It Means |
|-------|--------------|
| 6/6 phases fully complete | ✅ System is fully operational |
| 4-5/6 phases complete | 🟡 Check which skills are missing, re-upload |
| 2-3/6 phases complete | ❌ Core skills not loaded — verify uploads |
| 1/6 phases complete | ❌ Mega-prompt not set as instructions — fix that first |

---

## If It Doesn't Work

1. **Generic output / no personalization** → Fill in business config properly
2. **"I don't have access to X skill"** → Upload that SKILL.md to the project
3. **No HTML dashboard** → Explicitly ask: "Create an HTML artifact showing the results"
4. **Copy scores below 80** → Ask: "Run the autoresearch scoring again and iterate until 85+"
5. **Stops after Phase 3** → Ask: "Continue to Phase 4" — may need manual chaining

---

## The "One Command" Test

Once confident everything works, test the ONE-COMMAND version:

```
Run the full lead engine for TestCo AI, a B2B SaaS for marketing teams.
Target: Content managers and VPs at 50-500 person SaaS companies in US/UK.
Dry run. Show all 7 phases. Create dashboard.
```

This is what a user would type. If this single prompt produces the full output → 
the system is working end-to-end as designed. ✅
