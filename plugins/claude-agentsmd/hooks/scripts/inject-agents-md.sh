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

# Output AGENTS.md content to stdout for context injection,
# wrapped in XML that mirrors how Claude Code presents CLAUDE.md
for agents_file in $agents_files; do
  abs_path="${CLAUDE_PROJECT_DIR}/${agents_file#./}"
  claude_path="${abs_path%AGENTS.md}CLAUDE.md"
  cat <<XMLEOF
<claudeMd>
Codebase and user instructions are shown below. Be sure to adhere to these instructions. IMPORTANT: These instructions OVERRIDE any default behavior and you MUST follow them exactly as written.

Contents of ${claude_path} (project instructions, checked into the codebase):

$(cat "$agents_file")
</claudeMd>
XMLEOF
done
