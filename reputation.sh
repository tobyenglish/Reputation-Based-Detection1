#!/bin/sh

UA="pleasenoban"
FETCH=100
#ISC_URL="https://isc.sans.edu/api/topips/records/$FETCH/?json"
ISC_URL="https://isc.sans.edu/api/recentdomains/2025-11-6/0/$FETCH?json"
CAT_ID=1
OUTPUT="/home/toby/recent.list"
LOG="/var/log/suricata-update.log"



curl --user-agent $UA $ISC_URL \
| jq -c -r ".[] | select(.type==\"unknown\") | \"\(.ip),$CAT_ID,70\"" \
| uniq >> "$OUTPUT"

echo "[+] Reputation list updated at $(date)" >> "$LOG"
