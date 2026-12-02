# Guide d'installation et de mise en service du Raspberry Pi

Ce guide décrit toutes les étapes pour préparer la carte SD, démarrer le Raspberry Pi, récupérer le projet depuis GitHub et exécuter le script de collecte.

---

## 1. Préparation de la carte SD (depuis un PC)

1. Insérer une carte SD vierge dans le lecteur du PC.
2. Ouvrir le logiciel **Raspberry Pi Imager**.
3. Configurer les options suivantes :
   * **Modèle de Raspberry Pi :** Sélectionner le modèle utilisé (ex. Raspberry Pi 4 ou 5).
   * **Système d'exploitation (OS) :** Choisir **Raspberry Pi OS (64-bit)**.
   * **Stockage :** Sélectionner la carte SD insérée.
4. Cliquer sur **Suivant**, puis sur **Modifier les réglages** (personnalisation de l'OS) :
   * **Général :** Définir le nom d'hôte (ex. `projet-X`), créer le compte utilisateur (`projet-X`) avec son mot de passe, configurer le réseau Wi-Fi (SSID et mot de passe) et régler la localisation (fuseau horaire `Europe/Paris`, clavier `fr`).
   * **Services :** Cocher **Activer SSH** (choisir l'authentification par mot de passe).
5. Enregistrer les réglages et lancer l'**écriture** sur la carte SD (attention : toutes les données de la carte seront effacées).

---

## 2. Démarrage et connexion à distance (SSH)

1. Retirer la carte SD du PC et l'insérer dans le Raspberry Pi (hors tension).
2. Brancher l'alimentation du Raspberry Pi et patienter environ 1 à 2 minutes le temps du premier démarrage et de la connexion au Wi-Fi.
3. Ouvrir un terminal (Invite de commandes / PowerShell sous Windows, ou Terminal sous Linux/macOS) sur le PC et se connecter en SSH :

```bash
ssh projet-X@projet-X.local
