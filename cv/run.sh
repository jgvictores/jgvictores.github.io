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

# Inject SEO metadata, canonical/alternate links, and Schema.org JSON-LD into HTML <head>
cat <<EOF > head_meta.tmp
<link rel="canonical" href="https://jgvictores.com/cv/JuanGVictoresCV.html" />
<link rel="alternate" type="application/pdf" href="https://jgvictores.com/cv/JuanGVictoresCV.pdf" title="Juan G. Victores — Curriculum Vitae (PDF)" />
<meta name="description" content="Academic Curriculum Vitae of Juan G. Victores (Juan Carlos González Victores), Associate Professor at UC3M, Researcher in Robotics and AI at RoboticsLab (UC3M), Robotics Society Collaborator at ASROB (UC3M), and Coordinator of GTRob (CEA)." />
<meta name="author" content="Juan G. Victores" />
<meta property="og:type" content="profile" />
<meta property="og:title" content="Juan G. Victores — Curriculum Vitae" />
<meta property="og:description" content="Publications, patents, PhD supervision, editorial roles, peer review, and academic service of Juan G. Victores (UC3M, RoboticsLab, ASROB, GTRob/CEA)." />
<meta property="og:url" content="https://jgvictores.com/cv/JuanGVictoresCV.html" />
<script type="application/ld+json">
{
  "@context": "https://schema.org",
  "@type": "ProfilePage",
  "url": "https://jgvictores.com/cv/JuanGVictoresCV.html",
  "dateModified": "$(date -u +%Y-%m-%d)",
  "mainEntity": {
    "@type": "Person",
    "@id": "https://jgvictores.com/#person",
    "name": "Juan G. Victores",
    "alternateName": ["Juan Carlos González Victores", "J. G. Victores"],
    "jobTitle": "Associate Professor",
    "description": "Associate Professor at UC3M, Researcher in Robotics and AI at RoboticsLab (UC3M), Robotics Society Collaborator at ASROB (UC3M), and Coordinator of Grupo Temático de Robótica (GTRob) at Comité Español de Automática (CEA). PhD in Electrical Engineering, Electronics and Automation.",
    "url": "https://jgvictores.com/",
    "affiliation": [
      {
        "@type": "CollegeOrUniversity",
        "name": "Universidad Carlos III de Madrid (UC3M)",
        "url": "https://www.uc3m.es"
      },
      {
        "@type": "ResearchOrganization",
        "name": "RoboticsLab (UC3M)",
        "url": "https://roboticslab.uc3m.es/"
      }
    ],
    "memberOf": [
      {
        "@type": "Organization",
        "name": "Comité Español de Automática (CEA) — Grupo Temático de Robótica (GTRob)",
        "url": "https://www.ceautomatica.es/es/grupos/robotica"
      },
      {
        "@type": "Organization",
        "name": "ASROB (UC3M)",
        "url": "https://asrob.uc3m.es"
      }
    ],
    "hasCredential": {
      "@type": "EducationalOccupationalCredential",
      "credentialCategory": "degree",
      "name": "PhD in Electrical Engineering, Electronics and Automation"
    },
    "knowsAbout": [
      "Robotics",
      "Artificial Intelligence",
      "Assistive Robotics",
      "Humanoid Robotics",
      "Teleoperation",
      "Construction Robotics",
      "Cognitive Robotics"
    ],
    "sameAs": [
      "https://orcid.org/0000-0002-3080-3467",
      "https://scholar.google.com/citations?user=qawKnNkAAAAJ",
      "https://www.scopus.com/authid/detail.uri?authorId=36716896800",
      "https://www.webofscience.com/wos/author/record/262396",
      "https://www.researchgate.net/profile/Juan_Victores",
      "https://linkedin.com/in/jgvictores",
      "https://github.com/jgvictores",
      "https://sourceforge.net/u/jgvictores/profile",
      "https://x.com/jgvictores",
      "https://www.youtube.com/@jgvictores",
      "https://www.slideshare.net/JuanGVictores",
      "https://roboticslab.uc3m.es/author/jcgvicto"
    ]
  }
}
</script>
EOF

awk '
/<title>.*<\/title>/ {
  sub(/<title>.*<\/title>/, "<title>Juan G. Victores — Curriculum Vitae</title>")
}
/<\/head>/ {
  while ((getline line < "head_meta.tmp") > 0) print line
  close("head_meta.tmp")
}
{ print }
' JuanGVictoresCV.html > JuanGVictoresCV.html.tmp
mv JuanGVictoresCV.html.tmp JuanGVictoresCV.html
rm -f head_meta.tmp
cat custom.css >> JuanGVictoresCV.css