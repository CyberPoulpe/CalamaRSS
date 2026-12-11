#!/bin/bash

cd "$(dirname "$0")" || exit

url="https://cvefeed.io/rssfeed/latest.xml"
mot="Active Directory|GLPI|Microsoft|gitlab|debian|zabbix|KEYCLOAK|proxmox|VMWARE|SYNOLOGY|phpIPAM|BOOKSTACK|grafana|graylog|fortinet|IIS|Docker|PostgreSQL|MariaDB|Apache|Nginx|Windows Server"
criticite="\|\s*(CRITICAL|HIGH)"
old="ancien_feed.xml"
new="nouveau_feed.xml"
discord="https://discordapp.com/api/webhooks/XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX" # a changer

curl -s "$url" > "$new"

extraire_titre_et_lien() {
    cat "$1" | tr -d '\r\n' \
             | sed 's/<\/item>/<\/item>\n/g' \
             | grep -iE "($mot|$criticite)" \
             | sed -n 's/.*<title>\(.*\)<\/title>.*<link>\(.*\)<\/link>.*/\1|\2/p' \
             | sort
}

if [ -f "$old" ]; then

    comm -13 <(extraire_titre_et_lien "$old") <(extraire_titre_et_lien "$new") \
    | while IFS='|' read -r titre lien; do
        echo "Nouveau : $titre"

        payload=$(jq -n \
            --arg t "$titre" \
            --arg l "$lien" \
            '{"content": " ^=^z  **\($t)**\n ^=^t^w \($l)"}')

        # Send to Discord
        curl -s -H "Content-Type: application/json" \
             -X POST \
             -d "$payload" \
             "$discord"
    done

fi

cp "$new" "$old"
