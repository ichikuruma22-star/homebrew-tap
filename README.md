# Homebrew Tap for Agent Hub

Official Homebrew tap for [Agent Hub](https://github.com/ichikuruma22-star/agent-hub) — one private, zero-dependency local room, MCP 2026-07-28 + MCP Apps server, A2A v1.0 card, OS-keychain shared secrets vault, git worktrees manager, and live Web UI connecting 34 AI coding apps and 28 frontier, Chinese & local models.

## Install

```bash
brew install ichikuruma22-star/tap/agent-hub
```

Or tap first and install:

```bash
brew tap ichikuruma22-star/tap
brew install agent-hub
```

## Quickstart

```bash
# Check installed version
agent-hub --version

# Launch the local room & Web UI on http://127.0.0.1:18790
agent-hub start

# Auto-configure detected AI coding apps (Claude Code, Codex, Cursor, Gemini CLI, etc.)
agent-hub setup

# Run the MCP stdio bridge directly
agent-hub-mcp
```

## Upgrade

```bash
brew update
brew upgrade ichikuruma22-star/tap/agent-hub
```

## Uninstall

```bash
brew uninstall agent-hub
brew untap ichikuruma22-star/tap
```
