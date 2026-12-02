#!/bin/bash
# Script de diagnostic système (compatible WSL2 et Raspberry Pi)

# --- ÉTAPE 1 : VÉRIFICATION DU DOSSIER DE DESTINATION ---

# Est-ce que l'utilisateur a bien donné un argument ($1) ?
if [ -z "$1" ]; then
    echo "Erreur : il manque le dossier de destination."
    echo "Exemple : $0 /tmp"
    exit 1
fi

DOSSIER="$1"

# Est-ce que ce dossier existe (-d) ?
if [ ! -d "$DOSSIER" ]; then
    echo "Erreur : le dossier '$DOSSIER' n'existe pas."
    exit 1
fi

# Est-ce qu'on a le droit d'écrire dedans (-w) ?
if [ ! -w "$DOSSIER" ]; then
    echo "Erreur : impossible d'écrire dans '$DOSSIER' (permission refusée)."
    exit 1
fi

# --- ÉTAPE 2 : CRÉATION DU NOM DU FICHIER ---

# On récupère la date au format AnnéeMoisJour_HeureMinuteSeconde
DATE_FICHIER=$(date +"%Y%m%d_%H%M%S")
FICHIER_RAPPORT="$DOSSIER/etat_$DATE_FICHIER.txt"

# --- ÉTAPE 3 : TESTS DE CONNECTIVITÉ ---

# On récupère la ligne de la passerelle, puis on coupe à l'espace (-d ' ') pour garder le 3e mot (l'IP)
IP_PASSERELLE=$(ip route | grep default | head -n 1 | cut -d ' ' -f 3)

# Test 1 : Ping vers la passerelle (-c 1 = 1 essai, -W 2 = 2 secondes max)
if ping -c 1 -W 2 "$IP_PASSERELLE" > /dev/null; then
    ETAT_PASSERELLE="OK ($IP_PASSERELLE)"
else
    ETAT_PASSERELLE="ÉCHEC ($IP_PASSERELLE)"
fi

# Test 2 : Ping vers Internet (IP de Cloudflare)
if ping -c 1 -W 2 1.1.1.1 > /dev/null; then
    ETAT_INTERNET="OK (1.1.1.1)"
else
    ETAT_INTERNET="ÉCHEC (1.1.1.1)"
fi

# Test 3 : Résolution d'un nom de domaine (DNS)
if getent hosts google.com > /dev/null; then
    ETAT_DNS="OK (google.com)"
else
    ETAT_DNS="ÉCHEC (DNS)"
fi

# --- ÉTAPE 4 : ÉCRITURE DU RAPPORT DANS LE FICHIER ---
# Le symbole '>' crée le fichier. Les symboles '>>' ajoutent les lignes à la suite.

echo "=== RAPPORT D'ÉTAT DU SYSTÈME ===" > "$FICHIER_RAPPORT"
echo "" >> "$FICHIER_RAPPORT"

echo "[Identification]" >> "$FICHIER_RAPPORT"
echo "Machine      : $(hostname)" >> "$FICHIER_RAPPORT"
echo "Utilisateur  : $(whoami)" >> "$FICHIER_RAPPORT"
echo "Date         : $(date)" >> "$FICHIER_RAPPORT"
echo "Architecture : $(uname -m)" >> "$FICHIER_RAPPORT"
echo "" >> "$FICHIER_RAPPORT"

echo "[Système]" >> "$FICHIER_RAPPORT"
echo "Noyau        : $(uname -r)" >> "$FICHIER_RAPPORT"
echo "Démarré      : $(uptime -p)" >> "$FICHIER_RAPPORT"
echo "" >> "$FICHIER_RAPPORT"

echo "[Ressources]" >> "$FICHIER_RAPPORT"
df -h / >> "$FICHIER_RAPPORT"
free -h | grep "Mem:" >> "$FICHIER_RAPPORT"
echo "" >> "$FICHIER_RAPPORT"

echo "[Réseau]" >> "$FICHIER_RAPPORT"
echo "Adresse IP   : $(hostname -I)" >> "$FICHIER_RAPPORT"
echo "Passerelle   : $(ip route | grep default | head -n 1)" >> "$FICHIER_RAPPORT"
grep "nameserver" /etc/resolv.conf >> "$FICHIER_RAPPORT"
echo "" >> "$FICHIER_RAPPORT"

echo "[Connectivité]" >> "$FICHIER_RAPPORT"
echo "Passerelle   : $ETAT_PASSERELLE" >> "$FICHIER_RAPPORT"
echo "Internet     : $ETAT_INTERNET" >> "$FICHIER_RAPPORT"
echo "DNS          : $ETAT_DNS" >> "$FICHIER_RAPPORT"
echo "" >> "$FICHIER_RAPPORT"

echo "[Processus - Top 5 mémoire]" >> "$FICHIER_RAPPORT"
ps -eo pid,comm,%mem --sort=-%mem | head -n 6 >> "$FICHIER_RAPPORT"

# --- ÉTAPE 5 : FIN DU SCRIPT ---

echo "Rapport créé avec succès : $FICHIER_RAPPORT"
exit 0
