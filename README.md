# claude-agentsmd

A Claude Code plugin that syncs `AGENTS.md` → `CLAUDE.md` recursively across your entire project tree.

## What it does

- Before every prompt, finds all `AGENTS.md` files in your project
- Copies each to a sibling `CLAUDE.md` in the same directory
- Adds `CLAUDE.md` to `.gitignore` (if not already present)

## Why

Some tools and workflows standardise on `AGENTS.md` for agent instructions. Claude Code reads `CLAUDE.md`. This plugin keeps them in sync transparently.

## Install

### From a marketplace

```bash
/plugin marketplace add intellectronica/claude-agentsmd
/plugin install claude-agentsmd@intellectronica-claude-agentsmd
```

### Local testing

```bash
/plugin marketplace add /path/to/directory-containing-this-plugin
/plugin install claude-agentsmd@your-marketplace-name
```

Then restart Claude Code.

## How it works

Uses a `UserPromptSubmit` hook that runs a shell script before each prompt is processed. The script:

1. `find`s all `AGENTS.md` files (excluding `.git/`)
2. `cp`s each to a sibling `CLAUDE.md`
3. Ensures `CLAUDE.md` is in `.gitignore`

The hook has a 10-second timeout and produces no output on success.

## Requirements

- Claude Code v2.0.12 or higher (plugin support)
- `bash`, `find`, `cp`, `grep` (standard on macOS and Linux)

## Licence

CC0 1.0 Universal
