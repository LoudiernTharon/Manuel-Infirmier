# 📚 Profession Infirmière - Dossier Sociologique SH10

> **Analyse sociologique du travail infirmier : Entre vocation et désillusion**

[![LaTeX](https://img.shields.io/badge/LaTeX-008080?style=flat&logo=latex&logoColor=white)](https://www.latex-project.org/)
[![License: CC BY-NC-SA 4.0](https://img.shields.io/badge/License-CC%20BY--NC--SA%204.0-lightgrey.svg)](https://creativecommons.org/licenses/by-nc-sa/4.0/)
[![UTC](https://img.shields.io/badge/UTC-SH10-FFD911)](https://www.utc.fr/)

## 📋 Présentation

Ce dossier constitue un travail d'analyse sociologique réalisé dans le cadre de l'UV **SH10** (Sciences Humaines) à l'**Université de Technologie de Compiègne (UTC)**.

### Thématique

L'étude porte sur la **profession infirmière** en France, à travers une analyse croisée de trois entretiens semi-directifs menés auprès de professionnelles aux profils contrastés :
- Une infirmière vacataire (reconversion après 15 ans d'aide-soignante)
- Une infirmière expérimentée (14 ans en onco-hématologie)
- Une jeune diplômée (3 ans en chirurgie plastique)

### Problématique

> *En quoi les contradictions vécues par les infirmiers (gestion, domination, reconnaissance) éclairent-elles les dysfonctionnements du système de santé français ?*

### Cadre théorique

Le dossier mobilise plusieurs cadres conceptuels :
- **Christophe Dejours** : Travail prescrit vs travail réel
- **Michel Crozier & Erhard Friedberg** : L'acteur et le système
- **Axel Honneth** : Théorie de la reconnaissance
- **Pierre Bourdieu** : Domination symbolique
- **Pascale Molinier** : Le care et le genre

## 🏗️ Structure du projet

```
Profession-Infirmière/
├── rapport.tex              # Document principal (version épurée)
├── annexes/
│   ├── references.bib       # Bibliographie BibTeX
│   ├── entretiens/          # Transcriptions des entretiens
│   │   ├── 1.tex            # Entretien Madame X
│   │   ├── 2.tex            # Entretien Madame Y
│   │   └── 3.tex            # Entretien Nassila
│   └── sources/             # Documents de référence
├── Makefile                 # Automatisation de la compilation
├── compile.sh               # Script de compilation alternatif
└── README.md                # Ce fichier
```

## 🔀 Branches disponibles

| Branche | Description | Usage |
|---------|-------------|-------|
| **`main`** | Version épurée (packages LaTeX standard) | ✅ Compilation universelle |
| `style-utc` | Version stylisée (classe UTC personnalisée) | Rendu officiel UTC |

> **Note** : La branche `main` utilise uniquement des packages LaTeX standard pour une compatibilité maximale. Pour le style UTC officiel, utilisez la branche `style-utc`.

## 🚀 Compilation

### Prérequis

- Distribution LaTeX (TeX Live, MiKTeX ou MacTeX)
- Biber (gestionnaire de bibliographie)
- latexmk (optionnel, recommandé)

### Commandes

```bash
# Avec Make (recommandé)
make pdf

# Avec latexmk
latexmk -pdf rapport.tex

# Compilation manuelle
pdflatex rapport.tex
biber rapport
pdflatex rapport.tex
pdflatex rapport.tex
```

## 📖 Contenu du dossier

### Parties principales

1. **Présentation générale du contexte**
   - Le métier d'infirmier en France
   - Organisation du travail hospitalier
   - Hiérarchie hospitalière

2. **Problématique et cadre théorique**
   - Hypothèses interprétatives
   - Cadres théoriques mobilisés
   - Données statistiques contextuelles

3. **Analyse sociologique croisée**
   - L'écart prescrit/réel
   - Les relations d'autorité
   - La crise de la reconnaissance
   - La médicalisation du rôle infirmier
   - Genre, classe et trajectoires

4. **Conclusion et perspectives**

### Annexes

- Transcriptions intégrales des entretiens
- Fiches pratiques pour étudiants IFSI
- Réflexion sur l'utilisation de l'IA

## 👥 Auteurs

- **Loudiern THARON**
- **Hérald NKOUNKOU**  
- **Alicia RANDRIANARIMANANA**

*Sous la direction de* **Mme. Teke-Laurent Nicole**

## 📅 Contexte académique

- **UV** : SH10 - Sciences Humaines
- **Semestre** : Automne 2024
- **Établissement** : Université de Technologie de Compiègne (UTC)

## 📄 Licence

Ce travail est placé sous licence [Creative Commons Attribution - Pas d'Utilisation Commerciale - Partage dans les Mêmes Conditions 4.0 International](https://creativecommons.org/licenses/by-nc-sa/4.0/deed.fr).

---

<p align="center">
  <i>« La reconnaissance n'est pas un luxe : c'est un besoin fondamental. »</i><br>
  — Axel Honneth
</p>
