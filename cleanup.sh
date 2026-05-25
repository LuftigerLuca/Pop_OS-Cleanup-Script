#!/bin/bash

set -euo pipefail

#colors & formatting
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
BOLD='\033[1m'
RESET='\033[0m'

# helperfunctions
header() { echo -e "\n${CYAN}${BOLD}▶ $1${RESET}"; }
ok()     { echo -e "  ${GREEN}✔${RESET} $1"; }
info()   { echo -e "  ${YELLOW}→${RESET} $1"; }
freed()  { echo -e "  ${GREEN}💾 Freigegeben: $1${RESET}"; }
