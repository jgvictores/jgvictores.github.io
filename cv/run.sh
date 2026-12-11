#!/bin/sh
set -u
set -e

# Apply BibTeX cleanups directly to the tracked victores.bib
sed -i '/   note = {/d' victores.bib
sed -i "s/@inbook/@incollection/g" victores.bib
sed -i "s/@article{victores2014thesis/@phdthesis{victores2014thesis/g" victores.bib

# Compile the LaTeX document (Reduced to 3 pdflatex passes)
pdflatex JuanGVictoresCV.tex
bibtex JuanGVictoresCV.aux
pdflatex JuanGVictoresCV.tex
pdflatex JuanGVictoresCV.tex

# Generate the HTML
make4ht -u JuanGVictoresCV.tex
# Let the HTML layout expand naturally to fit the screen
sed -i 's|</head>|<link rel="canonical" href="https://jgvictores.com/cv/JuanGVictoresCV.html" /></head>|' JuanGVictoresCV.html
sed -i 's/max-width:80ch;/max-width:none;/g' JuanGVictoresCV.css

# Polish ToC hierarchy and left-align Research Stays table
cat << 'EOF' >> JuanGVictoresCV.css
.tableofcontents .sectionToc { font-weight: bold; display: inline-block; margin-top: 0.4em; }
.tableofcontents .subsectionToc { margin-left: 2em; }
div.tabular { text-align: left; }
table.tabular { margin-left: 0; margin-right: auto; }
EOF
