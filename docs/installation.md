L'installation du Raspberry Pi se fait par la carte SD en utilisant Raspberry Pi Imager
En selectionnant :
- son raspberry, 
- son OS soit Raspberry Pi OS (64-bit)
- le stockage
- la personnalisation (nom d'hôte, localisation, wi-fi, accès a distance(prendre le ssh) et ne pas activer le Raspberry Pi Connect)
- faire l'écriture

Ensuite il faut le mettre dans le Raspberry Pi et le brancher.

Pour si connecter il faut aller sur le cmd et faire **ssh projet-X@projet-X.local** (changer le x par le numero de votre Raspberry Pi).

Il faut installer le dépot github en faisant un **pull git@github.com:moumoune/poste-collecte.git **
Apres il faut aller dans le fichier et d'exectuer le script en présisent ou le mettre ensuite soit : **./etat_systeme.sh /(le nom du fichier pour l'enregistrer)**.

Enfin le récuperer et faire un **cat** pour le lire.
