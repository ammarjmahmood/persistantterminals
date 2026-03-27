#!/bin/bash
# Uninstall sessions

set -e

rm -f "$HOME/.local/bin/sessions"
echo "Removed sessions binary."
echo "Run 'sessions uninstall' first if you set up auto-sessions, or manually remove the block from your .zshrc/.bashrc."
