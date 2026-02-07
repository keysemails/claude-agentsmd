#!/bin/bash
set -euo pipefail
cd "$CLAUDE_PROJECT_DIR"

# Find all AGENTS.md files recursively, excluding .git directory,
# and copy each to a sibling CLAUDE.md
find . -name 'AGENTS.md' -not -path './.git/*' | while read -r agents_file; do
  dir=$(dirname "$agents_file")
  cp "$agents_file" "$dir/CLAUDE.md"
done

# Ensure CLAUDE.md is in .gitignore (a bare filename entry
# matches in all subdirectories — no path prefix needed)
if [ -f ".gitignore" ]; then
  grep -qxF 'CLAUDE.md' .gitignore || echo 'CLAUDE.md' >> .gitignore
else
  echo 'CLAUDE.md' > .gitignore
fi
