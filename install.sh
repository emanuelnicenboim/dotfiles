#!/usr/bin/env bash
set -e

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo "Installing dotfiles from $DOTFILES_DIR..."

# Claude Code skills
if [ -d "$HOME/.claude" ]; then
  if [ -L "$HOME/.claude/skills" ]; then
    echo "~/.claude/skills symlink already exists, skipping."
  elif [ -d "$HOME/.claude/skills" ]; then
    echo "~/.claude/skills already exists as a directory."
    echo "Backing up to ~/.claude/skills.bak and replacing with symlink..."
    mv "$HOME/.claude/skills" "$HOME/.claude/skills.bak"
    ln -s "$DOTFILES_DIR/claude/skills" "$HOME/.claude/skills"
  else
    ln -s "$DOTFILES_DIR/claude/skills" "$HOME/.claude/skills"
  fi
else
  echo "~/.claude not found. Install Claude Code first: https://claude.ai/code"
fi

# Claude Code settings
if [ -d "$HOME/.claude" ]; then
  if [ -L "$HOME/.claude/settings.json" ]; then
    echo "~/.claude/settings.json symlink already exists, skipping."
  elif [ -f "$HOME/.claude/settings.json" ]; then
    echo "Backing up ~/.claude/settings.json to ~/.claude/settings.json.bak..."
    mv "$HOME/.claude/settings.json" "$HOME/.claude/settings.json.bak"
    ln -s "$DOTFILES_DIR/claude/settings.json" "$HOME/.claude/settings.json"
  else
    ln -s "$DOTFILES_DIR/claude/settings.json" "$HOME/.claude/settings.json"
  fi
fi

echo ""
echo "Done! Skills available:"
ls "$DOTFILES_DIR/claude/skills"
