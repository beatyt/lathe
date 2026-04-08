#!/usr/bin/env bash
# spinner.sh — Braille-dot CLI spinner.

_SPINNER_PID=""

_spinner_loop() {
    local label="$1"
    local frames='⠋⠙⠹⠸⠼⠴⠦⠧⠇⠏'
    local n=${#frames}
    local i=0
    while true; do
        printf "\r  %s %s" "${frames:$i:1}" "$label"
        i=$(( (i + 1) % n ))
        sleep 0.1
    done
}

spinner_start() {
    local label="${1:-Working...}"
    _spinner_loop "$label" &
    _SPINNER_PID=$!
}

spinner_stop() {
    if [[ -n "$_SPINNER_PID" ]]; then
        kill "$_SPINNER_PID" 2>/dev/null
        wait "$_SPINNER_PID" 2>/dev/null
        _SPINNER_PID=""
    fi
    printf "\r\033[K"
}
