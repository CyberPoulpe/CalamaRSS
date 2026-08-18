#!/bin/bash
# ==============================================================================
# Project: CalamaRSS
# Description: Light & fast CVE RSS Feed monitor sending Discord alerts.
# ==============================================================================

# Force execution directory to script location (cron safety)
cd "$(dirname "$0")" || exit

# --- CONFIGURATION ---
URL="https://cvefeed.io/rssfeed/latest.xml"
MOTS_CLES="Active Directory|Mahara|GLPI|Linux|Microsoft|gitlab|windows|debian|zabbix|matrix|KEYCLOAK|proxmox|VMWARE|SYNOLOGY|phpIPAM|BOOKSTACK"
OLD_FEED="calamrss_old.xml"
NEW_FEED="calamrss_new.xml"

# Replace with your Discord Webhook URL
DISCORD_WEBHOOK_URL="https://discordapp.com/api/webhooks/YOUR_WEBHOOK_ID/YOUR_WEBHOOK_TOKEN"
# ---------------------

# 1. Fetch current feed
curl -s "$URL" > "$NEW_FEED"

# Extract Title and Link separated by "|"
extraire_titre_et_lien() {
    cat "$1" | tr -d '\r\n' \
             | sed 's/<\/item>/<\/item>\n/g' \
             | grep -iE "$MOTS_CLES" \
             | sed -n 's/.*<title>\(.*\)<\/title>.*<link>\(.*\)<\/link>.*/\1|\2/p' \
             | sort
}

# 2. Process feed updates
if [ -f "$OLD_FEED" ]; then

    comm -13 <(extraire_titre_et_lien "$OLD_FEED") <(extraire_titre_et_lien "$NEW_FEED") \
    | while IFS='|' read -r titre lien; do
        echo "[CalamaRSS] New alert detected: $titre"
        
        # Build JSON payload
        payload=$(jq -n \
            --arg t "$titre" \
            --arg l "$lien" \
            '{"content": "🦑 **[CalamaRSS]** 🚨 **\($t)**\n🔗 \($l)"}')

        # Send alert to Discord
        curl -s -H "Content-Type: application/json" \
             -X POST \
             -d "$payload" \
             "$DISCORD_WEBHOOK_URL"
    done

fi

# 3. Rotate reference feed
cp "$NEW_FEED" "$OLD_FEED"
