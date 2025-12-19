#!/bin/bash
# ============================================================================
# Script de compilation LaTeX - Profession Infirmière
# ============================================================================
# Alternative à latexmk pour les systèmes où il n'est pas disponible
# Usage: ./compile.sh [options]
# ============================================================================

set -e  # Arrêter en cas d'erreur

# === CONFIGURATION ===
MAIN="rapport"
BUILD_DIR="build"
MAX_RUNS=3

# Couleurs pour l'affichage
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
BOLD='\033[1m'
NC='\033[0m' # No Color

# === FONCTIONS UTILITAIRES ===
print_header() {
    echo ""
    echo -e "${BOLD}${BLUE}╔══════════════════════════════════════════════════════════════╗${NC}"
    echo -e "${BOLD}${BLUE}║          COMPILATION DU RAPPORT - ${MAIN}.tex                ║${NC}"
    echo -e "${BOLD}${BLUE}╚══════════════════════════════════════════════════════════════╝${NC}"
    echo ""
}

print_step() {
    echo -e "${BLUE}► $1${NC}"
}

print_success() {
    echo -e "${GREEN}✓ $1${NC}"
}

print_warning() {
    echo -e "${YELLOW}⚠ $1${NC}"
}

print_error() {
    echo -e "${RED}✗ $1${NC}"
}

# === VÉRIFICATION DES PRÉREQUIS ===
check_prerequisites() {
    local missing=0
    
    if ! command -v pdflatex &> /dev/null; then
        print_error "pdflatex n'est pas installé"
        missing=1
    fi
    
    if ! command -v biber &> /dev/null; then
        print_error "biber n'est pas installé"
        missing=1
    fi
    
    if [ $missing -eq 1 ]; then
        echo ""
        echo "Installation recommandée :"
        echo "  sudo apt install texlive-full"
        exit 1
    fi
}

# === CONFIGURATION DES CHEMINS ===
setup_paths() {
    export TEXINPUTS=".:./utc-report:./utc-common:./annexes:./annexes/entretiens:${TEXINPUTS:-}"
    export BIBINPUTS=".:./annexes:${BIBINPUTS:-}"
}

# === CRÉATION DU DOSSIER BUILD ===
setup_build_dir() {
    if [ ! -d "$BUILD_DIR" ]; then
        mkdir -p "$BUILD_DIR"
        print_success "Dossier $BUILD_DIR créé"
    fi
}

# === COMPILATION PDFLATEX ===
run_pdflatex() {
    local pass=$1
    print_step "Compilation LaTeX (passe $pass/$MAX_RUNS)..."
    
    if pdflatex -interaction=nonstopmode \
                -halt-on-error \
                -file-line-error \
                -shell-escape \
                -output-directory="$BUILD_DIR" \
                "$MAIN.tex" > /dev/null 2>&1; then
        print_success "Passe $pass terminée"
        return 0
    else
        # En cas d'erreur, relancer avec sortie visible
        print_warning "Erreur détectée, affichage des détails..."
        pdflatex -interaction=nonstopmode \
                 -halt-on-error \
                 -file-line-error \
                 -shell-escape \
                 -output-directory="$BUILD_DIR" \
                 "$MAIN.tex"
        return 1
    fi
}

# === COMPILATION BIBER ===
run_biber() {
    print_step "Compilation Biber (bibliographie)..."
    
    if [ -f "$BUILD_DIR/$MAIN.bcf" ]; then
        cd "$BUILD_DIR"
        if biber --quiet "$MAIN" 2>/dev/null; then
            cd ..
            print_success "Bibliographie générée"
            return 0
        else
            biber "$MAIN"
            cd ..
            return $?
        fi
    else
        print_warning "Pas de fichier .bcf trouvé, biber ignoré"
        return 0
    fi
}

# === VÉRIFICATION DE RECOMPILATION NÉCESSAIRE ===
needs_rerun() {
    local log_file="$BUILD_DIR/$MAIN.log"
    
    if [ -f "$log_file" ]; then
        if grep -q "Rerun to get" "$log_file" || \
           grep -q "Please rerun" "$log_file" || \
           grep -q "Label(s) may have changed" "$log_file"; then
            return 0  # Recompilation nécessaire
        fi
    fi
    return 1  # Pas de recompilation nécessaire
}

# === COMPILATION COMPLÈTE ===
compile_full() {
    print_header
    check_prerequisites
    setup_paths
    setup_build_dir
    
    # Première passe
    run_pdflatex 1
    
    # Biber
    run_biber
    
    # Passes supplémentaires si nécessaire
    local run=2
    while [ $run -le $MAX_RUNS ] && needs_rerun; do
        run_pdflatex $run
        ((run++))
    done
    
    # Vérification finale
    if [ -f "$BUILD_DIR/$MAIN.pdf" ]; then
        echo ""
        print_success "Compilation terminée avec succès !"
        echo -e "${GREEN}  → PDF disponible : $BUILD_DIR/$MAIN.pdf${NC}"
        echo ""
    else
        print_error "Erreur : le PDF n'a pas été généré"
        exit 1
    fi
}

# === COMPILATION RAPIDE ===
compile_quick() {
    echo -e "${YELLOW}⚡ Compilation rapide (1 passe, sans bibliographie)...${NC}"
    check_prerequisites
    setup_paths
    setup_build_dir
    
    run_pdflatex 1
    
    if [ -f "$BUILD_DIR/$MAIN.pdf" ]; then
        print_success "Compilation rapide terminée : $BUILD_DIR/$MAIN.pdf"
    fi
}

# === NETTOYAGE ===
clean() {
    echo -e "${YELLOW}🧹 Nettoyage des fichiers temporaires...${NC}"
    
    # Fichiers temporaires dans build/
    rm -f "$BUILD_DIR"/*.aux "$BUILD_DIR"/*.log "$BUILD_DIR"/*.out
    rm -f "$BUILD_DIR"/*.toc "$BUILD_DIR"/*.lof "$BUILD_DIR"/*.lot
    rm -f "$BUILD_DIR"/*.bbl "$BUILD_DIR"/*.blg "$BUILD_DIR"/*.bcf
    rm -f "$BUILD_DIR"/*.run.xml "$BUILD_DIR"/*.fls "$BUILD_DIR"/*.fdb_latexmk
    rm -f "$BUILD_DIR"/*.synctex.gz "$BUILD_DIR"/*.synctex
    
    # Fichiers temporaires à la racine
    rm -f *.aux *.log *.out *.toc *.lof *.lot
    rm -f *.bbl *.blg *.bcf *.run.xml
    rm -f *.fls *.fdb_latexmk *.synctex.gz
    
    print_success "Nettoyage terminé (PDF conservé)"
}

# === NETTOYAGE COMPLET ===
distclean() {
    clean
    echo -e "${RED}🗑 Suppression du PDF...${NC}"
    rm -f "$BUILD_DIR/$MAIN.pdf"
    rm -f "$MAIN.pdf"
    print_success "Nettoyage complet terminé"
}

# === OUVERTURE DU PDF ===
view() {
    if [ -f "$BUILD_DIR/$MAIN.pdf" ]; then
        echo -e "${BLUE}📄 Ouverture de $MAIN.pdf...${NC}"
        if command -v evince &> /dev/null; then
            evince "$BUILD_DIR/$MAIN.pdf" &
        elif command -v okular &> /dev/null; then
            okular "$BUILD_DIR/$MAIN.pdf" &
        elif command -v xdg-open &> /dev/null; then
            xdg-open "$BUILD_DIR/$MAIN.pdf" &
        else
            print_error "Aucun visualiseur PDF trouvé"
        fi
    else
        print_error "PDF non trouvé. Compilez d'abord avec : $0"
    fi
}

# === AIDE ===
show_help() {
    echo ""
    echo -e "${BOLD}${BLUE}Script de compilation LaTeX${NC}"
    echo ""
    echo -e "${BOLD}Usage :${NC} $0 [commande]"
    echo ""
    echo -e "${BOLD}Commandes :${NC}"
    echo "  (aucune)     Compilation complète avec bibliographie"
    echo "  quick        Compilation rapide (1 passe)"
    echo "  clean        Nettoie les fichiers temporaires"
    echo "  distclean    Nettoie tout (y compris le PDF)"
    echo "  view         Ouvre le PDF"
    echo "  help         Affiche cette aide"
    echo ""
    echo -e "${BOLD}Exemples :${NC}"
    echo "  $0           # Compile le rapport complet"
    echo "  $0 quick     # Compilation rapide"
    echo "  $0 clean     # Nettoie les temporaires"
    echo ""
}

# === POINT D'ENTRÉE ===
case "${1:-}" in
    quick)
        compile_quick
        ;;
    clean)
        clean
        ;;
    distclean)
        distclean
        ;;
    view)
        view
        ;;
    help|--help|-h)
        show_help
        ;;
    "")
        compile_full
        ;;
    *)
        print_error "Commande inconnue : $1"
        show_help
        exit 1
        ;;
esac
