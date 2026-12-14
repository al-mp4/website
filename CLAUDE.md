# Notes for Claude sessions

Five skills live in `.claude/skills/`. Use the first four on every task in this repo, and browser-use when a task needs a real browser:

- **i-have-adhd**: how to talk to the owner. Loaded at session start by `.claude/hooks/load-skills.sh`. If it is missing from context, read `.claude/skills/i-have-adhd/SKILL.md`.
- **ponytail**: smallest complete change, verify before moving on. Loaded at session start by the same hook.
- **ui-ux-pro-max**: layout, design and frontend work. Its search script runs offline: `python3 .claude/skills/ui-ux-pro-max/scripts/search.py "<query>" --domain ux`. The site's approved palette and fonts win over its suggestions.
- **humanizer**: every word a visitor reads on the site.
- **browser-use**: drive a real browser (click through the site, screenshots). Needs a one-time setup per cloud session:
  ```sh
  pip install -q browser-use
  CH=$(find /opt/pw-browsers -name chrome -type f | head -1)
  "$CH" --headless --no-sandbox --remote-debugging-port=9333 about:blank &
  export BU_CDP_URL=http://127.0.0.1:9333 ANONYMIZED_TELEMETRY=false
  ```
  Then `browser-use <<'PY' ... PY` as the skill describes. No API key needed for this local mode.

Only `github-upload/` is published to GitHub Pages. Keep skill files and notes out of it.
