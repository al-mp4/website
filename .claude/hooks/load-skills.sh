#!/usr/bin/env sh
# SessionStart hook: turns on the always-on skills (i-have-adhd, ponytail) for every session.
# Repo version of the plugins' own SessionStart hooks: it only reads the SKILL.md files
# and prints them (frontmatter stripped). No network, no writes, never blocks startup.
dir="${CLAUDE_PROJECT_DIR:-.}/.claude/skills"
for s in i-have-adhd ponytail; do
  f="$dir/$s/SKILL.md"
  [ -f "$f" ] || continue
  echo "$(echo "$s" | tr a-z A-Z) MODE ACTIVE (always-on for this repo)."
  awk 'NR==1 && /^---/ {fm=1; next} fm && /^---/ {fm=0; next} !fm' "$f"
  echo
done
exit 0
