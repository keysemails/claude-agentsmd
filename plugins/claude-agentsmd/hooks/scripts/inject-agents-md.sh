#!/bin/bash
set -euo pipefail
cd "$CLAUDE_PROJECT_DIR"

# Find all AGENTS.md files recursively, excluding .git directory
agents_files=$(find . -name 'AGENTS.md' -not -path './.git/*' | sort)

# Copy each to a sibling CLAUDE.md and collect content for injection
for agents_file in $agents_files; do
  dir=$(dirname "$agents_file")
  cp "$agents_file" "$dir/CLAUDE.md"
done

# Ensure CLAUDE.md is in .gitignore
if [ -f ".gitignore" ]; then
  grep -qxF 'CLAUDE.md' .gitignore || echo 'CLAUDE.md' >> .gitignore
else
  echo 'CLAUDE.md' > .gitignore
fi

# Output AGENTS.md content to stdout for context injection
for agents_file in $agents_files; do
  echo "Contents of ${agents_file}:"
  echo ""
  cat "$agents_file"
  echo ""
done
