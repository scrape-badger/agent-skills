#!/bin/sh
# Copy the skills scrapebadger.com publishes into skills/, byte for byte.
set -eu
cd "$(dirname "$0")/.."
index=$(curl -fsS https://scrapebadger.com/.well-known/agent-skills/index.json)
for name in $(printf '%s' "$index" | python3 -c 'import json,sys; print(" ".join(s["name"] for s in json.load(sys.stdin)["skills"]))'); do
  mkdir -p "skills/$name"
  curl -fsS "https://scrapebadger.com/.well-known/agent-skills/$name/SKILL.md" -o "skills/$name/SKILL.md"
done
echo "synced"
