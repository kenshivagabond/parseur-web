#!/bin/bash

log=access.log
option=''

while getopts "iphma" opt; do
	case $opt in
	     i) option="ip" ;;
	     p) option="top_page" ;;
	     h) option="code_http" ;;
	     m) option="methodes_http" ;;
 	     a) option="alert" ;;
	     ?) echo "Option invalide : rappelle option -i:top ip , -p : page les plus visités, -h : codes http,-m méthodes http, -a alert, -t trafic" >&2; exit 1 ;;
	     :) echo "Requiert un argument : rappelle option -i:top ip, -p : page les plus visités, -h : codes http , -m méthodes http,-a : alert, -t trafic" >&2; exit 1 ;; 
	esac
done

if [ $# -eq 0  ] || [ $# -gt 1 ]; then

	echo "Argument inexacte (pas d'argument ou trop d'argument): rappelle option -i:top ip, -p : page les plus visités, -h : codes http , -m méthodes http,-a : alert, -t trafic"

fi


echo "Analyseur créer par KENSHI"

if [ "$option" == "ip" ]; then
	echo "Top 10 IPs:"
	res=$(grep -oE "([0-9]{1,3}\.){3}[0-9]{1,3}" $log | sort | uniq -c | sort -nr | head -10)
	echo "$res" | while read count ip; do
		echo "$ip : $count requêtes"
	done
fi

if [ "$option" == "top_page" ]; then
	echo "Top 10 des pages:"
	res=$(grep -oP '"[A-Z]+ \K[^ ?]+' $log | sort | uniq -c | sort -nr | head -10)
	echo "$res" | while read count http; do
		echo "$http : $count visites"
	done
fi
if [ "$option" == "code_http" ]; then
	echo "Répartition des codes HTTP:"
	res=$(grep -oP 'HTTP/1\.1" \K[0-9]+' $log | sort | uniq -c)
	echo "$res" | while read count req; do
		echo "$req : $count requêtes"
	done
fi
if [ "$option" == "methodes_http" ]; then
	echo "Méthode HTTP:"
	res=$(grep -oP '[A-Z]+(?= /)' $log | sort | uniq -c)
	echo "$res" | while read count met; do
		echo "$met : $count requêtes"
	done
fi
if [ "$option" == "alert" ]; then
	echo "Alerte! :"
	a1=$(grep "admin" $log | grep -oE '[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}' | sort | uniq -c)
	echo "$a1" | while read count intr; do
		echo "$intr : $count tentatives sur un fichier admin"
	done
fi

