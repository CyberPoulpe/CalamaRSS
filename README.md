# 🦑 CalamaRSS

> **Outil de veille CVE ultra-léger en Bash pour l'alerte de sécurité en temps réel.**  
> Surveillance des flux RSS de vulnérabilités, filtrage par mots-clés d'infrastructure et notifications instantanées sur Discord.

![License](https://img.shields.io/github/license/CyberPoulpe/CalamaRSS?style=flat-square)
![Language](https://img.shields.io/github/languages/top/CyberPoulpe/CalamaRSS?style=flat-square)
![Stars](https://img.shields.io/github/stars/CyberPoulpe/CalamaRSS?style=flat-square)

---

## 🎯 Aperçu & Objectif

**CalamaRSS** est un script Bash minimaliste conçu pour les administrateurs système et les équipes sécurité qui souhaitent automatiser leur veille de vulnérabilités (CVE) sans surcharger leur infrastructure. 

L'outil interroge les flux RSS de sécurité (par défaut `cvefeed.io`), filtre les alertes selon vos technologies cibles (*Active Directory, Linux, Proxmox, GLPI, etc.*) et pousse uniquement les nouvelles vulnérabilités identifiées vers un salon **Discord** via un Webhook.

---

## ✨ Fonctionnalités clés

- ⚡ **Zero-overhead** : Pas de Docker, pas de Python, pas de Node.js. Exécution native et ultra-rapide en tâche de fond.
- 🎯 **Filtrage ciblé** : Surveillance sur-mesure restreinte aux briques logicielles composant réellement votre SI.
- 🛠️ **Parsing fiable** : Traitement robuste via `jq` pour gérer les caractères spéciaux sans altérer les requêtes API Discord.
- 🧠 **Anti-doublon intelligent** : Utilisation de la commande native `comm` pour garantit qu'aucune alerte n'est envoyée deux fois.
- ⏱️ **Cron-ready** : Gestion automatique des chemins relatifs pour une exécution planifiée sans accroc.

---

## 🚀 Installation & Prérequis

### Prérequis

Assurez-vous que les paquets de base suivants sont installés sur votre système Linux (*Debian, Ubuntu, RHEL, Arch, etc.*) :
- `curl`
- `grep` & `sed`
- `jq`

Sur Debian / Ubuntu :
```bash
sudo apt update && sudo apt install curl jq -y
```

### Installation

```bash
# Cloner le dépôt
git clone [https://github.com/CyberPoulpe/CalamaRSS.git](https://github.com/CyberPoulpe/CalamaRSS.git)
cd CalamaRSS

# Rendre le script exécutable
chmod +x calamrss.sh
```

---

## 💡 Utilisation & Configuration

### 1. Configuration

Éditez le script `calamrss.sh` (ou le fichier de configuration associé) pour renseigner :
1. **L'URL du Webhook Discord** de votre salon d'alerte.
2. **Vos mots-clés d'infrastructure** (ex: `Proxmox`, `Windows Server`, `Debian`, `Fortinet`, `GLPI`).

### 2. Lancement manuel

```bash
./calamrss.sh
```

### 3. Automatisation (Crontab)

Pour exécuter une vérification toutes les heures, ajoutez cette entrée à votre crontab (`crontab -e`) :

```bash
0 * * * * /chemin/vers/CalamaRSS/calamrss.sh >/dev/null 2>&1
```

---

## 🛡️ Sécurité & Avertissement

Ce script est fourni à des fins de veille défensive (*Blue Team*) et d'administration système. L'utilisateur est seul responsable de l'exactitude de ses configurations et de l'utilisation de ses Webhooks.

---

## 📄 Licence & Contact

- **Licence :** MIT — voir [LICENSE](LICENSE)
- **Auteur :** CyberPoulpe
- **GitHub :** [@CyberPoulpe](https://github.com/CyberPoulpe)# 🦑 CalamaRSS

> **Outil de veille CVE ultra-léger en Bash pour l'alerte de sécurité en temps réel.**  
> Surveillance des flux RSS de vulnérabilités, filtrage par mots-clés d'infrastructure et notifications instantanées sur Discord.

![License](https://img.shields.io/github/license/CyberPoulpe/CalamaRSS?style=flat-square)
![Language](https://img.shields.io/github/languages/top/CyberPoulpe/CalamaRSS?style=flat-square)
![Stars](https://img.shields.io/github/stars/CyberPoulpe/CalamaRSS?style=flat-square)

---

## 🎯 Aperçu & Objectif

**CalamaRSS** est un script Bash minimaliste conçu pour les administrateurs système et les équipes sécurité qui souhaitent automatiser leur veille de vulnérabilités (CVE) sans surcharger leur infrastructure. 

L'outil interroge les flux RSS de sécurité (par défaut `cvefeed.io`), filtre les alertes selon vos technologies cibles (*Active Directory, Linux, Proxmox, GLPI, etc.*) et pousse uniquement les nouvelles vulnérabilités identifiées vers un salon **Discord** via un Webhook.

---

## ✨ Fonctionnalités clés

- ⚡ **Zero-overhead** : Pas de Docker, pas de Python, pas de Node.js. Exécution native et ultra-rapide en tâche de fond.
- 🎯 **Filtrage ciblé** : Surveillance sur-mesure restreinte aux briques logicielles composant réellement votre SI.
- 🛠️ **Parsing fiable** : Traitement robuste via `jq` pour gérer les caractères spéciaux sans altérer les requêtes API Discord.
- 🧠 **Anti-doublon intelligent** : Utilisation de la commande native `comm` pour garantit qu'aucune alerte n'est envoyée deux fois.
- ⏱️ **Cron-ready** : Gestion automatique des chemins relatifs pour une exécution planifiée sans accroc.

---

## 🚀 Installation & Prérequis

### Prérequis

Assurez-vous que les paquets de base suivants sont installés sur votre système Linux (*Debian, Ubuntu, RHEL, Arch, etc.*) :
- `curl`
- `grep` & `sed`
- `jq`

Sur Debian / Ubuntu :
```bash
sudo apt update && sudo apt install curl jq -y
```

### Installation

```bash
# Cloner le dépôt
git clone [https://github.com/CyberPoulpe/CalamaRSS.git](https://github.com/CyberPoulpe/CalamaRSS.git)
cd CalamaRSS

# Rendre le script exécutable
chmod +x calamrss.sh
```

---

## 💡 Utilisation & Configuration

### 1. Configuration

Éditez le script `calamrss.sh` (ou le fichier de configuration associé) pour renseigner :
1. **L'URL du Webhook Discord** de votre salon d'alerte.
2. **Vos mots-clés d'infrastructure** (ex: `Proxmox`, `Windows Server`, `Debian`, `Fortinet`, `GLPI`).

### 2. Lancement manuel

```bash
./calamrss.sh
```

### 3. Automatisation (Crontab)

Pour exécuter une vérification toutes les heures, ajoutez cette entrée à votre crontab (`crontab -e`) :

```bash
0 * * * * /chemin/vers/CalamaRSS/calamrss.sh >/dev/null 2>&1
```

---

## 🛡️ Sécurité & Avertissement

Ce script est fourni à des fins de veille défensive (*Blue Team*) et d'administration système. L'utilisateur est seul responsable de l'exactitude de ses configurations et de l'utilisation de ses Webhooks.

---

## 📄 Licence & Contact

- **Licence :** MIT — voir [LICENSE](LICENSE)
- **Auteur :** CyberPoulpe
- **GitHub :** [@CyberPoulpe](https://github.com/CyberPoulpe)
