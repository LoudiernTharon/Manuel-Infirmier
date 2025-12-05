# Makefile pour la compilation du dossier sociologique
# Profession Infirmière - SH10

# Variables
TEX = pdflatex
BIB = biber
MAIN = rapport
OUTPUT_DIR = build

# Cible par défaut
all: pdf

# Compilation complète avec bibliographie
pdf:
	@echo "=== Première compilation LaTeX ==="
	$(TEX) -output-directory=$(OUTPUT_DIR) $(MAIN).tex || mkdir -p $(OUTPUT_DIR) && $(TEX) -output-directory=$(OUTPUT_DIR) $(MAIN).tex
	@echo "=== Compilation Biber (bibliographie) ==="
	cd $(OUTPUT_DIR) && $(BIB) $(MAIN)
	@echo "=== Deuxième compilation LaTeX ==="
	$(TEX) -output-directory=$(OUTPUT_DIR) $(MAIN).tex
	@echo "=== Troisième compilation LaTeX (références croisées) ==="
	$(TEX) -output-directory=$(OUTPUT_DIR) $(MAIN).tex
	@echo "=== Copie du PDF final ==="
	cp $(OUTPUT_DIR)/$(MAIN).pdf ./$(MAIN).pdf
	@echo "=== Compilation terminée : $(MAIN).pdf ==="

# Compilation rapide (sans bibliographie)
quick:
	@mkdir -p $(OUTPUT_DIR)
	$(TEX) -output-directory=$(OUTPUT_DIR) $(MAIN).tex
	cp $(OUTPUT_DIR)/$(MAIN).pdf ./$(MAIN).pdf

# Nettoyage des fichiers temporaires
clean:
	@echo "Nettoyage des fichiers temporaires..."
	rm -rf $(OUTPUT_DIR)
	rm -f *.aux *.log *.out *.toc *.bbl *.blg *.bcf *.run.xml
	@echo "Nettoyage terminé."

# Nettoyage complet (y compris PDF)
cleanall: clean
	rm -f $(MAIN).pdf

# Création du dossier build
setup:
	mkdir -p $(OUTPUT_DIR)

# Aide
help:
	@echo "Commandes disponibles :"
	@echo "  make        - Compilation complète avec bibliographie"
	@echo "  make pdf    - Idem"
	@echo "  make quick  - Compilation rapide sans bibliographie"
	@echo "  make clean  - Supprime les fichiers temporaires"
	@echo "  make cleanall - Supprime tout (y compris le PDF)"
	@echo "  make help   - Affiche cette aide"

.PHONY: all pdf quick clean cleanall setup help
