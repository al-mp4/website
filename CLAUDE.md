# Notes for Claude sessions

Four skills live in `.claude/skills/`. Use them on every task in this repo:

- **i-have-adhd**: how to talk to the owner. Loaded at session start by `.claude/hooks/load-skills.sh`. If it is missing from context, read `.claude/skills/i-have-adhd/SKILL.md`.
- **ponytail**: smallest complete change, verify before moving on. Loaded at session start by the same hook.
- **ui-ux-pro-max**: layout, design and frontend work. Its search script runs offline: `python3 .claude/skills/ui-ux-pro-max/scripts/search.py "<query>" --domain ux`. The site's approved palette and fonts win over its suggestions.
- **humanizer**: every word a visitor reads on the site.

Only `github-upload/` is published to GitHub Pages. Keep skill files and notes out of it.
