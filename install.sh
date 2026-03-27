#!/bin/bash
# sessions installer
# Usage: curl -fsSL https://raw.githubusercontent.com/ammarmahmood/sessions/main/install.sh | bash

set -e

BOLD='\033[1m'
GREEN='\033[32m'
DIM='\033[2m'
RESET='\033[0m'

INSTALL_DIR="$HOME/.local/bin"

echo -e "${BOLD}Installing sessions...${RESET}"

# Check for tmux
if ! command -v tmux &>/dev/null; then
    echo "tmux is required. Install it first:"
    echo "  macOS:  brew install tmux"
    echo "  Ubuntu: sudo apt install tmux"
    echo "  Fedora: sudo dnf install tmux"
    exit 1
fi

# Create install directory
mkdir -p "$INSTALL_DIR"

# Download or copy sessions script
if [ -f "$(dirname "$0")/sessions" ]; then
    cp "$(dirname "$0")/sessions" "$INSTALL_DIR/sessions"
else
    curl -fsSL "https://raw.githubusercontent.com/ammarmahmood/sessions/main/sessions" -o "$INSTALL_DIR/sessions"
fi

chmod +x "$INSTALL_DIR/sessions"

# Add to PATH if needed
SHELL_RC=""
if [ -n "$ZSH_VERSION" ] || [ "$SHELL" = */zsh ]; then
    SHELL_RC="$HOME/.zshrc"
elif [ -n "$BASH_VERSION" ]; then
    SHELL_RC="$HOME/.bashrc"
fi

if [ -n "$SHELL_RC" ]; then
    if ! echo "$PATH" | grep -q "$INSTALL_DIR" && ! grep -q "$INSTALL_DIR" "$SHELL_RC" 2>/dev/null; then
        echo "export PATH=\"$INSTALL_DIR:\$PATH\"" >> "$SHELL_RC"
        echo -e "${DIM}Added $INSTALL_DIR to PATH in $SHELL_RC${RESET}"
    fi
fi

echo -e "${GREEN}Installed!${RESET}"
echo ""
echo -e "Run ${GREEN}sessions setup${RESET} to enable auto-persistent terminals."
echo -e "Run ${GREEN}sessions help${RESET} for usage."
echo ""
echo -e "${DIM}Restart your terminal or run: source $SHELL_RC${RESET}"
