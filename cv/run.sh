#!/bin/sh
set -u
set -e

# Generate a sanitized BibTeX build artifact without touching tracked victores.bib
sed -e '/   note = {/d' \
    -e 's/@inbook/@incollection/g' \
    -e 's/@article{victores2014thesis/@phdthesis{victores2014thesis/g' \
    victores.bib > victores_clean.bib

# Compile the LaTeX document
pdflatex JuanGVictoresCV.tex
bibtex JuanGVictoresCV.aux
pdflatex JuanGVictoresCV.tex
pdflatex JuanGVictoresCV.tex

# Generate the HTML
make4ht -u JuanGVictoresCV.tex
sed 's|</head>|<link rel="canonical" href="https://jgvictores.com/cv/JuanGVictoresCV.html" /></head>|' JuanGVictoresCV.html > JuanGVictoresCV.html.tmp
mv JuanGVictoresCV.html.tmp JuanGVictoresCV.html
cat custom.css >> JuanGVictoresCV.css
