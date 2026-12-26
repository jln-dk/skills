#!/usr/bin/env bash
# Links every skill in skills/ into ~/.claude/skills/, so Claude Code loads them from this folder.
# Safe to run again (after a pull, or when a skill is added). Never touches ~/.claude/skills/synced
# (claude.ai's own synced skills) or a real folder that isn't a link.
set -euo pipefail

repo="$(cd "$(dirname "$0")" && pwd)"
target="${CLAUDE_SKILLS_DIR:-$HOME/.claude/skills}"
mkdir -p "$target"

for dir in "$repo"/skills/*/; do
  name="$(basename "$dir")"
  link="$target/$name"
  if [ -e "$link" ] && [ ! -L "$link" ]; then
    echo "skip  $name (a real folder is in the way: $link)"
    continue
  fi
  ln -sfn "${dir%/}" "$link"
  echo "link  $name"
done

# Links into this repo whose skill was deleted or renamed
for link in "$target"/*; do
  [ -L "$link" ] || continue
  dest="$(readlink "$link")"
  case "$dest" in "$repo"/skills/*) [ -e "$dest" ] || { rm "$link"; echo "gone  $(basename "$link")"; } ;; esac
done
