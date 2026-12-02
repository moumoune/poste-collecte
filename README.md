# poste-collecte

Poste de collecte permettant de relever automatiquement l'état système et réseau d'une machine Linux (Raspberry Pi ou PC) dans un rapport horodaté.

## Contenu du dépôt

* `README.md` : Présentation du projet et guide d'utilisation rapide
* `.gitignore` : Exclusion des fichiers temporaires et des rapports générés
* `scripts/etat_systeme.sh` : Script Bash de collecte des données système et réseau
* `docs/installation.md` : Procédure complète de mise en service du Raspberry Pi
* `docs/reseau.md` : Configuration réseau et tests de connectivité

## Installation

Cloner le dépôt depuis GitHub et entrer dans le dossier du projet :

    git clone https://github.com/moumoune/poste-collecte.git
    cd poste-collecte

## Utilisation

Rendre le script exécutable, puis le lancer en précisant en argument un dossier de destination existant (par exemple `/tmp`) :

    chmod +x scripts/etat_systeme.sh
    ./scripts/etat_systeme.sh /tmp

Le chemin du rapport généré s'affiche dans le terminal. Pour lire son contenu :

    cat /tmp/etat_*.txt

---

**Auteur :** Alix Mathurin
