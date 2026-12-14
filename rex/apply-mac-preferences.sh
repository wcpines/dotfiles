#!/bin/bash
set -euo pipefail

if [[ "$(uname -s)" != Darwin ]]; then
    echo "This script requires macOS." >&2
    exit 1
fi

if pgrep -x Rex >/dev/null; then
    echo "Quit Rex before applying its Mac preferences." >&2
    exit 1
fi

# Write only portable display settings. Leave custom themes and device state alone.
domain=com.superlogical.rex
defaults write "$domain" Workspace.appearance -string system
defaults write "$domain" Workspace.interfaceStyle -string useTheme
defaults write "$domain" Workspace.sidebarCollapsed -bool false
defaults write "$domain" Workspace.sidebarPosition -string left
defaults write "$domain" Workspace.tabBarEdge -string top
defaults write "$domain" Workspace.tabIconCount -int 3
defaults write "$domain" Workspace.tabIconTintMode -string off
defaults write "$domain" Workspace.tabStyle -string vertical
defaults write "$domain" Workspace.tabsFillAvailableSpace -bool false
defaults write "$domain" Workspace.terminalFontName -string "FiraCode Nerd Font Mono"
defaults write "$domain" Workspace.terminalFontPointSize -float 15
defaults write "$domain" Workspace.toolbarBehavior -string alwaysShow
