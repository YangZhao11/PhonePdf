#!/bin/bash
# Combine chapters of Andrews lecture notes on differential geometry.
# https://maths-people.anu.edu.au/~andrews/DG/

"/System/Library/Automator/Combine PDF Pages.action/Contents/MacOS/join" -o book.pdf DG_chap{1..20}.pdf
gs -sDEVICE=pdfwrite -q -dBATCH -dNOPAUSE -sOutputFile=book_indexed.pdf index.info -f book.pdf
podofobox book_indexed.pdf book_crop.pdf media 6000 17700 38000 56500
