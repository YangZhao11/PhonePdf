#!/bin/bash
# Combine chapters of Andrews lecture notes on differential geometry.
# https://maths-people.anu.edu.au/~andrews/DG/

# Download
for i in {1..20}
do curl -O https://maths-people.anu.edu.au/~andrews/DG/DG_chap$i.pdf
done

# Merge
"/System/Library/Automator/Combine PDF Pages.action/Contents/MacOS/join" -o book.pdf DG_chap{1..20}.pdf
# Add index
gs -sDEVICE=pdfwrite -q -dBATCH -dNOPAUSE -sOutputFile=book_indexed.pdf Andrews_DG.info -f book.pdf
# Crop
podofobox book_indexed.pdf book_crop.pdf media 6000 17700 38000 56500
