# 🦑 CalamaRSS

**CalamaRSS** est un outil de veille CVE ultra-léger écrit en Bash. Il surveille les flux RSS de sécurité (par défaut `cvefeed.io`), filtre les alertes en fonction de vos mots-clés d'infrastructure (Active Directory, Linux, Proxmox, GLPI...) et expédie les nouveautés instantanément sur votre salon Discord.

---

## 💡 Fonctionnalités

- **Zero-overhead** : Pas de Docker, pas de Python, pas de Node.js. Exécution instantanée en tâche de fond.
- **Filtrage ciblé** : Surveillez uniquement les technologies qui composent votre SI.
- **Parsing fiable** : Utilise `jq` pour gérer les caractères spéciaux sans casser l'API Discord.
- **Diff intelligent** : Utilise la commande native `comm` pour ne jamais envoyer deux fois la même alerte.
- **Cron-ready** : Intègre la gestion automatique des chemins relatifs pour l'automatisation.

---

## 🛠️ Prérequis

Assurez-vous que les paquets de base sont présents sur votre système Linux (Debian/Ubuntu/RHEL) :

- `curl`
- `sed` / `grep`
- `jq`

Sur Debian/Ubuntu :
```bash
sudo apt update && sudo apt install curl jq -y
