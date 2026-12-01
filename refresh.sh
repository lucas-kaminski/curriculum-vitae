#!/usr/bin/env bash
# Rebuilds the CV when the month turns: durations ("1y 7m") and "Last updated" only change then.
# Runs hourly from cron (~/.claude/loops/lib/cron); a no-op until the month changes.
set -euo pipefail
cd "$(dirname "$0")"
git pull --ff-only -q
last="$(git log -1 --format=%ad --date=format:%Y-%m -- docs/preview-1.png)"
[ "$last" = "$(date +%Y-%m)" ] && exit 0
./build.sh
git add docs/preview-1.png docs/preview-2.png
git commit -qm "chore: rebuild de $(date +%Y-%m)" && git push -q
