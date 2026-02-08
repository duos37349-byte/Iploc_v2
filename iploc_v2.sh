#!/bin/bash

# ---------- CONFIG ----------
DEV_NAME="S. M. Arafat"

NEON_BLUE="\e[38;5;45m"
NEON_PURPLE="\e[38;5;129m"
BOLD="\e[1m"
RESET="\e[0m"

# ---------- UTILS ----------
clear_screen() {
    clear
}

slow_print() {
    text="$1"
    delay="${2:-0.05}"
    for ((i=0; i<${#text}; i++)); do
        printf "%s" "${text:$i:1}"
        sleep "$delay"
    done
    echo
}

gradient_text() {
    text="$1"
    output=""
    for ((i=0; i<${#text}; i++)); do
        if (( i % 2 == 0 )); then
            output+="${NEON_BLUE}${text:$i:1}"
        else
            output+="${NEON_PURPLE}${text:$i:1}"
        fi
    done
    echo -e "${output}${RESET}"
}

# ---------- INTRO ANIMATION ----------
intro_animation() {
    clear_screen
    echo
    echo
    slow_print "        $(gradient_text "$DEV_NAME")" 0.08
    echo
    slow_print "      $(gradient_text "Initializing Tool...")" 0.04
    sleep 1.2
}

# ---------- BANNER ----------
banner() {
    echo -e "${NEON_PURPLE}============================================================"
    echo -e "${NEON_BLUE}${BOLD}   ARAFAT NEON IP INTELLIGENCE TOOL"
    echo -e "${NEON_PURPLE}   Developed by: ${NEON_BLUE}${DEV_NAME}"
    echo -e "${NEON_PURPLE}============================================================${RESET}"
    echo
}

# ---------- IP LOOKUP ----------
ip_lookup() {
    ip="$1"
    data=$(curl -s "http://ip-api.com/json/$ip")

    status=$(echo "$data" | jq -r '.status')

    if [[ "$status" == "success" ]]; then
        echo -e "${NEON_BLUE}${BOLD}🔍 IP INFORMATION"
        echo -e "${NEON_PURPLE}----------------------------------------"
        echo -e "${NEON_BLUE}IP Address : ${RESET}$ip"
        echo -e "${NEON_BLUE}Country    : ${RESET}$(echo "$data" | jq -r '.country')"
        echo -e "${NEON_BLUE}City       : ${RESET}$(echo "$data" | jq -r '.city')"
        echo -e "${NEON_BLUE}ISP        : ${RESET}$(echo "$data" | jq -r '.isp')"
        echo -e "${NEON_BLUE}Latitude   : ${RESET}$(echo "$data" | jq -r '.lat')"
        echo -e "${NEON_BLUE}Longitude  : ${RESET}$(echo "$data" | jq -r '.lon')"
        echo -e "${NEON_BLUE}Timezone   : ${RESET}$(echo "$data" | jq -r '.timezone')"
    else
        echo -e "${NEON_PURPLE}❌ Invalid IP or lookup failed"
    fi
}

# ---------- MAIN ----------
main() {
    intro_animation

    while true; do
        clear_screen
        banner
        read -p "$(echo -e "${NEON_BLUE}Enter IP address (or exit): ${RESET}")" ip

        if [[ "$ip" == "exit" ]]; then
            echo
            echo -e "${NEON_PURPLE}Thanks for using Arafat Neon Tool 👋"
            break
        fi

        echo
        ip_lookup "$ip"
        echo
        echo -e "${NEON_PURPLE}============================================================"
        read -p "$(echo -e "${NEON_BLUE}Press ENTER to continue...${RESET}")"
    done
}

main
