#!/usr/bin/env bash
set -euo pipefail

SCRIPT="$(dirname "$0")/install-agent-skills.sh"

bash -n "$SCRIPT"

for expected in \
  'https://raw.githubusercontent.com/clhbid/agent-context/main/scripts/install-agent-skills.sh' \
  'bash -c "$installer" install-agent-skills.sh "$@"'; do
  if ! grep -F -- "$expected" "$SCRIPT" > /dev/null; then
    echo "Missing required installer content: $expected" >&2
    exit 1
  fi
done
