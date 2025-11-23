## Parseur fichier logs de serveur web

Bien le bonjour, 

Aujourd'hui je vous publie un petit projet (le but étant pas le projet en lui même mais de me familiariser à la définition d'option en bash mais je vous le soumet quand même sa pourrait être utile who know ? )

Le projet fonctionne avec un fichier log que j'ai créer avec l'IA mais peut tout à fait fonctionner avec Apache 2 par exemple (remplacer acces.log dans la variable log par '/var/log/apache2/')

Voici une liste des options (d'autres comme trafic arriveront vous pouvez me soumettre vos idées quand vous voulez):

- i : top ip
- p: page les plus visités
- h : codes http
- m : méthodes http
- a : alert

Pour éxécuter se script vous pouvez toujours faire 'bash analyseur.sh' ou alors suivre cette série d'instruction (pour executer le fichier comme une vrai commande du type apt install par exemple)



```bash
mkdir ~/bin
cp mon_script.sh ~/bin/macommande
chmod +x ~/bin/macommande
echo 'export PATH="$HOME/bin:$PATH"' >> ~/.bashrc
source ~/.bashrc
```