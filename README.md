# GrowthKit

A Claude Code marketing toolkit that takes a client from website audit to action plan.

## Status
In development. Installation and skill validation work. End-to-end audit testing is in progress.

## Quick start
    git clone https://github.com/MEtheULTIMATEnerd/growthkit.git
    cd growthkit
    ./install.sh ~/clients/acme
    pip install reportlab
    cd ~/clients/acme && claude

Then run `/growthkit-help`, `/product-marketing`, `/market-audit <url>` and `/market-report-pdf <url>`.

## What I did
- Combined two open-source projects into one kit
- Connected the audit and proposal to a shared client profile
- Removed sample data that could appear in PDF reports
- Added an installer and the `growthkit-help` skill
- Updated commands and added skill and agent headers

I used AI assistance while building this.

## Roadmap
- Test audit accuracy and score consistency
- Budget optimizer
- CRM export import and a simple dashboard

## Credits
- [marketingskills](https://github.com/coreyhaines31/marketingskills) by Corey Haines: the base and most skills (MIT, see `LICENSE`)
- [ai-marketing-claude](https://github.com/zubair-trabzada/ai-marketing-claude) by Zubair Trabzada: audit, proposal, reporting, brand voice, agents, scripts and templates (MIT, see `licenses/`)
