#!/bin/bash
set -euo pipefail

# colors & formatting
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
BOLD='\033[1m'
RESET='\033[0m'

# helper functions
header() { echo -e "\n${CYAN}${BOLD}▶ $1${RESET}"; }
ok()     { echo -e "  ${GREEN}✔${RESET} $1"; }
info()   { echo -e "  ${YELLOW}→${RESET} $1"; }
freed()  { echo -e "  ${GREEN}💾 Freed: $1${RESET}"; }

# measure free disk space
before=$(df / --output=used | tail -1)
echo -e "${BOLD}"
echo "╔══════════════════════════════════════════╗"
echo "║        Pop!_OS Cleanup Script 🧹         ║"
echo "╚══════════════════════════════════════════╝"
echo -e "${RESET}"

# 1. APT
header "APT - Cleanup"
sudo apt-get autoremove --purge -y
sudo apt-get autoclean -y
ok "APT cleaned"
# 2. Flatpak
header "Flatpak - cleanup"
if command -v flatpak &>/dev/null; then
    flatpak uninstall --unused -y
    ok "Flatpak cleaned"
else
    info "Flatpak is not installed. Skipped."
fi

# 3. Systemd Journal
header "Systemd Journal – delete entries older than 2 weeks"
sudo journalctl --vacuum-time=2weeks
ok "Journal cleaned"

# 5. Trash
header "Empty trash"
TRASH_DIR="$HOME/.local/share/Trash"
if [ -d "$TRASH_DIR" ]; then
    trash_size=$(du -sh "$TRASH_DIR" 2>/dev/null | cut -f1)
    rm -rf "$TRASH_DIR/files/"* "$TRASH_DIR/info/"* 2>/dev/null || true
    freed "$trash_size"
    ok "Trash emptied"
else
    info "Trash is empty or does not exist"
fi

# Summary
after=$(df / --output=used | tail -1)
total_freed=$(( (before - after) / 1024 ))
echo -e "\n${BOLD}"
echo "╔══════════════════════════════════════════╗"
echo "║              Summary                     ║"
echo "╚══════════════════════════════════════════╝"
echo -e "${RESET}"
echo -e "  ${GREEN}${BOLD}💾 Total freed: ${total_freed} MB${RESET}"