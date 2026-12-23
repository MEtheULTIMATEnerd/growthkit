# GrowthKit

GrowthKit is a Claude Code marketing toolkit that takes a client from website audit to action plan. It combines the skill library in [marketingskills](https://github.com/coreyhaines31/marketingskills) with the auditing and reporting layer of [ai-marketing-claude](https://github.com/zubair-trabzada/ai-marketing-claude).

It is meant for freelancers, consultants and small agencies who want one kit per client.

> **Status: in development.** Installation and skill validation work. End-to-end audit testing is in progress.

## Contents

- [What are skills?](#what-are-skills)
- [How it works](#how-it-works)
- [What GrowthKit changes](#what-growthkit-changes)
- [Comparison](#comparison)
- [Available skills](#available-skills)
- [Installation](#installation)
- [Usage](#usage)
- [Project structure](#project-structure)
- [Limitations](#limitations)
- [Roadmap](#roadmap)
- [Credits and license](#credits-and-license)

## What are skills?

Skills are Markdown files that give Claude Code instructions for a particular job. Claude loads the relevant one when you ask for that job, or you can call it by name, such as `/seo-audit`.

## How it works

```mermaid
flowchart TD
    A["/product-marketing<br>client profile"] --> B["/market-audit<br>5 parallel agents"]
    B --> C["/market-report-pdf<br>client report"]
    B --> D["/market-proposal<br>scope and pricing"]
    B --> E["Do the work<br>SEO, copy, CRO, email, ads"]
```

The audit and proposal read the client profile at `.agents/product-marketing.md`, so their advice starts from the same facts.

The audit uses five agents: content, conversion, competitive, technical and strategy. It scores six weighted categories:

| Category | Weight |
|---|---|
| Content and messaging | 25% |
| Conversion | 20% |
| SEO and discoverability | 20% |
| Competitive positioning | 15% |
| Brand and trust | 10% |
| Growth and strategy | 10% |

Scores are a model's judgement against a rubric, not a measurement. Check findings against the live site.

## What GrowthKit changes

| Change | Why |
|---|---|
| One repo and one installer | No need to set up two projects separately |
| Audit and proposal read a shared client profile | Advice fits the business being audited |
| Audit asked to cite page evidence and mark unchecked items | Makes findings easier to verify |
| Removed sample data from the PDF script | A client report should never contain made-up results |
| Dropped overlapping skills from ai-marketing-claude | Avoids two skills competing for the same job |
| Added `/growthkit-help` | New users can see what is available |
| Updated commands and added skill and agent headers | Imported files work with the new names |

## Comparison

Yes = covered. No = not covered.

| Capability | marketingskills | ai-marketing-claude | GrowthKit today |
|---|---|---|---|
| SEO audit | Yes | Yes | Yes, from marketingskills |
| Copywriting | Yes | Yes | Yes, from marketingskills |
| Email sequences | Yes | Yes | Yes, from marketingskills |
| CRO and landing pages | Yes | Yes | Yes, from marketingskills |
| Paid ads | Yes | Yes | Yes, from marketingskills |
| Competitor analysis | Yes | Yes | Yes, from marketingskills, plus audit scoring |
| Social content | Yes | Yes | Yes, from marketingskills |
| AI search SEO | Yes | No | Yes |
| RevOps, churn, prospecting, ASO | Yes | No | Yes |
| Marketing plan | Yes | No | Yes |
| Attribution | Yes | No | Yes |
| Scored website audit | No | Yes | Yes, with client profile added |
| Parallel audit agents | No | Yes | Yes, for the audit |
| PDF client report | No | Yes | Yes, sample data removed |
| Client proposal | No | Yes | Yes, with client profile added |
| Brand voice analysis | No | Yes | Yes |
| Built-in help command | No | No | **Yes, added** |
| Budget optimizer | No | No | Planned |
| CRM data import | Guides only | No | Planned |
| Dashboard | No | No | Planned |
| White-label client portal | No | No | Later |
| Real-time personalization | No | No | Later |

The two source columns reflect the projects at the time they were combined.

## Available skills

59 skills. Most come from marketingskills, five from ai-marketing-claude, and `growthkit-help` is new.

### Setup and help

| Skill | What it does |
|---|---|
| `/growthkit-help` | Show what GrowthKit can do and where to start |
| `/product-marketing` | Create or update the product marketing context doc |
| `/customer-research` | Run or synthesize customer research |

### Audit and reporting

| Skill | What it does |
|---|---|
| `/market-audit` | Scored website audit using five parallel agents |
| `/market-report` | Markdown report from audit findings |
| `/market-report-pdf` | PDF report for a client |
| `/market-proposal` | Client proposal for marketing services |
| `/market-brand` | Analyze a website's brand voice and write guidelines |

### SEO and discovery

| Skill | What it does |
|---|---|
| `/seo-audit` | Audit or diagnose SEO |
| `/ai-seo` | Get cited and recommended in AI answers |
| `/programmatic-seo` | SEO pages at scale from templates and data |
| `/site-architecture` | Plan or restructure a website |
| `/schema` | Add, fix, or validate schema markup |
| `/aso` | Audit or optimize an App Store or Google Play listing |
| `/directory-submissions` | List a product in startup, SaaS, AI, MCP, and review directories |
| `/link-building` | Backlinks and mentions that lift rankings and AI citations |

### Content and copy

| Skill | What it does |
|---|---|
| `/copywriting` | Write or rewrite page copy |
| `/copy-editing` | Edit, tighten, proofread, or refresh existing copy |
| `/content-strategy` | Plan content |
| `/social` | Organic social content for LinkedIn, X, Instagram, TikTok, or Facebook |
| `/video` | Create video with AI tools or code |
| `/image` | Create, generate, edit, or optimize marketing images |

### Conversion

| Skill | What it does |
|---|---|
| `/cro` | More conversions from a page or form |
| `/signup` | Better signup, registration, and trial start flows |
| `/onboarding` | Better onboarding and activation |
| `/popups` | Create or improve popups, modals, slide-ins, sticky bars, and banners |
| `/paywalls` | Create or improve in-app paywalls and upgrade moments |

### Ads, email and outreach

| Skill | What it does |
|---|---|
| `/ads` | Plan, run, or fix paid ads on Google, Meta, and LinkedIn |
| `/ad-creative` | Write or judge ad creative |
| `/emails` | Create or improve automated email sequences |
| `/cold-email` | Write or run B2B cold outbound |
| `/sms` | SMS, MMS, or WhatsApp marketing |

### Growth and retention

| Skill | What it does |
|---|---|
| `/churn-prevention` | Reduce churn |
| `/referrals` | Referral and affiliate programs or word of mouth |
| `/free-tools` | Plan or build a free tool as marketing |
| `/lead-magnets` | Plan or improve a lead magnet |
| `/community-marketing` | Build or grow an online community |
| `/co-marketing` | Co-marketing partners or joint campaigns |
| `/influencer-marketing` | Creator, influencer, or ambassador partnerships |
| `/public-relations` | Press and media coverage |
| `/events` | Plan, run, sponsor, or speak at events |
| `/marketing-loops` | A recurring marketing job an AI agent runs on a cadence or trigger |

### Sales

| Skill | What it does |
|---|---|
| `/prospecting` | Find and qualify prospects for outbound |
| `/sales-enablement` | Sales collateral |
| `/revops` | Design revenue operations |
| `/competitors` | Create or audit comparison and alternative pages |
| `/competitor-profiling` | Research competitors into dated profiles |

### Strategy and measurement

| Skill | What it does |
|---|---|
| `/marketing-plan` | A full marketing or go-to-market plan for a client, an advised company, or their own product |
| `/marketing-ideas` | Marketing ideas or growth tactics for a software product |
| `/marketing-psychology` | Apply psychology to marketing |
| `/marketing-council` | Several expert takes on a marketing decision |
| `/reverse-engineer-marketing` | Know how another company grew and what to copy |
| `/launch` | Plan a product or feature launch |
| `/offers` | Design or improve the offer itself |
| `/pricing` | Set pricing and packaging |
| `/analytics` | Set up or audit analytics |
| `/attribution` | Work out which marketing drives revenue |
| `/conversion-tracking` | Set up, audit, or fix conversion tracking to Google Ads, Meta, GA4, LinkedIn, and TikTok |
| `/ab-testing` | Plan, run, or read A/B tests |

## Installation

You need macOS or Linux, Git, [Claude Code](https://code.claude.com/docs) and Python 3.

```bash
git clone https://github.com/MEtheULTIMATEnerd/growthkit.git
cd growthkit
./install.sh ~/clients/acme
pip install reportlab
cd ~/clients/acme && claude
```

The installer copies skills, agents, scripts, templates and tool guides into the client folder's `.claude` directory. Use one folder per client.

## Usage

```
/growthkit-help
/product-marketing
/market-audit https://example.com
/market-report-pdf https://example.com
/market-proposal Acme
```

You can also ask in plain language, for example "why isn't this page converting?"

## Project structure

```
skills/      skill instructions
agents/      the five audit agents
scripts/     page analysis, competitor scan, calendar and PDF scripts
templates/   email, calendar, launch and proposal templates
tools/       integration guides
licenses/    third-party license
install.sh   per-client installer
```

## Limitations

- Audit accuracy and score consistency are not yet verified.
- Some tool integrations need your own accounts and API keys.
- Nothing is sent or published automatically by the audit, report or proposal steps described here.

## Roadmap

1. Test audit accuracy and repeatability
2. Budget optimizer
3. CRM export import
4. Simple dashboard

## Credits and license

- [marketingskills](https://github.com/coreyhaines31/marketingskills) by Corey Haines (MIT, see `LICENSE`)
- [ai-marketing-claude](https://github.com/zubair-trabzada/ai-marketing-claude) by Zubair Trabzada (MIT, see `licenses/`)

I combined and adapted these projects with AI assistance. All credit for the original skills belongs to their authors.
