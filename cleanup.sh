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
header "APT - cleanup"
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