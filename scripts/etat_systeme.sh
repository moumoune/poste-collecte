#!/bin/bash
# Script de collecte de l'état du système (compatible WSL2 et Raspberry Pi)

# 1. Vérification de l'argument (dossier de destination)
if [ -z "$1" ]; then
    echo "Erreur : Veuillez préciser un dossier de destination en argument." >&2
    echo "Usage : $0 <dossier_destination>" >&2
    exit 1
fi

DOSSIER="$1"

# 2. Vérification de l'existence du dossier et des droits d'écriture
if [ ! -d "$DOSSIER" ]; then
    echo "Erreur : Le dossier '$DOSSIER' n'existe pas." >&2
    exit 1
fi

if [ ! -w "$DOSSIER" ]; then
    echo "Erreur : Vous n'avez pas les droits d'écriture sur '$DOSSIER'." >&2
    exit 1
fi

# 3. Création du nom de fichier horodaté (etat_AAAAMMJJ_HHMMSS.txt)
DATE_FICHIER=$(date +"%Y%m%d_%H%M%S")
# On retire un éventuel slash final sur $DOSSIER pour avoir un chemin propre
RAPPORT="${DOSSIER%/}/etat_${DATE_FICHIER}.txt"

# 4. Récupération des informations dynamiques
HOTE=$(hostname)
UTILISATEUR=$(whoami)
DATE_ACTUELLE=$(date)
ARCHI=$(uname -m)

NOYAU=$(uname -r)
UPTIME=$(uptime -p)

DISQUE=$(df -h / | tail -n 1)
MEMOIRE=$(free -h | awk '/^Mem:/ {print "Mem: " $7 " disponible sur " $2}')

IP_LOCALE=$(hostname -I | awk '{print $1}')
PASSERELLE_INFO=$(ip route | grep default | head -n 1)
PASSERELLE_IP=$(echo "$PASSERELLE_INFO" | awk '{print $3}')
DNS_SERVEURS=$(grep "^nameserver" /etc/resolv.conf | awk '{print $2}' | tr '\n' ' ')

# 5. Tests de connectivité (on teste la passerelle, Internet IP et le DNS)
if [ -n "$PASSERELLE_IP" ] && ping -c 1 -W 2 "$PASSERELLE_IP" > /dev/null 2>&1; then
    TEST_GW="OK ($PASSERELLE_IP)"
else
    TEST_GW="ÉCHEC ($PASSERELLE_IP)"
fi

if ping -c 1 -W 2 1.1.1.1 > /dev/null 2>&1; then
    TEST_NET="OK (1.1.1.1)"
else
    TEST_NET="ÉCHEC (1.1.1.1)"
fi

if getent hosts google.com > /dev/null 2>&1; then
    TEST_DNS="OK (google.com résolu)"
else
    TEST_DNS="ÉCHEC (résolution DNS)"
fi

# 6. Écriture du rapport dans le fichier
{
    echo "================================================================="
    echo "RAPPORT D'ÉTAT DU SYSTÈME - $DATE_ACTUELLE"
    echo "================================================================="
    echo ""
    echo "[Identification]"
    echo "Hôte : $HOTE | Utilisateur : $UTILISATEUR | Date : $DATE_ACTUELLE | Architecture : $ARCHI"
    echo ""
    echo "[Système]"
    echo "Noyau : $NOYAU | Temps de fonctionnement : $UPTIME"
    echo ""
    echo "[Ressources]"
    echo "Disque (/) : $DISQUE"
    echo "Mémoire    : $MEMOIRE"
    echo ""
    echo "[Réseau]"
    echo "Adresse IP : $IP_LOCALE"
    echo "Route      : $PASSERELLE_INFO"
    echo "DNS        : $DNS_SERVEURS"
    echo ""
    echo "[Connectivité]"
    echo "Passerelle : $TEST_GW"
    echo "Internet   : $TEST_NET"
    echo "DNS        : $TEST_DNS"
    echo ""
    echo "[Processus - Top 5 consommation mémoire]"
    ps -eo pid,comm,%mem --sort=-%mem | head -n 6
    echo "================================================================="
} > "$RAPPORT"

# 7. Affichage du chemin du rapport créé et code de sortie 0
echo "Rapport généré avec succès : $RAPPORT"
exit 0
