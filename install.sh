#!/usr/bin/env bash
# Link every skill and agent in this repository into ~/.claude so Claude Code
# picks them up. Safe to run again. Nothing that is not already a link is
# replaced.
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CLAUDE_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"

link() {
  local source="$1" target="$2"
  if [[ -e "$target" && ! -L "$target" ]]; then
    echo "skipped  $target (exists and is not a link; move it aside first)" >&2
    return
  fi
  ln -sfn "$source" "$target"
  echo "linked   $target -> $source"
}

mkdir -p "$CLAUDE_DIR/skills" "$CLAUDE_DIR/agents"

for skill in "$ROOT"/skills/*/; do
  [[ -f "$skill/SKILL.md" ]] || continue
  link "${skill%/}" "$CLAUDE_DIR/skills/$(basename "$skill")"
done

for agent in "$ROOT"/agents/*.md; do
  [[ -f "$agent" ]] || continue
  link "$agent" "$CLAUDE_DIR/agents/$(basename "$agent")"
done

echo "Done. Start a new Claude Code session to load them."
