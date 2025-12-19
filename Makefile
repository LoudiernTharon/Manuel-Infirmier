# Makefile pour le dossier sociologique - SH10
# VERSION STYLISEE UTC

MAIN := rapport
BUILD_DIR := build

.PHONY: all pdf clean help

all: pdf

pdf:
	@mkdir -p $(BUILD_DIR)
	@echo "Compilation du rapport (style UTC)..."
	pdflatex -output-directory=$(BUILD_DIR) -interaction=nonstopmode $(MAIN).tex || true
	cd $(BUILD_DIR) && biber $(MAIN) || true
	pdflatex -output-directory=$(BUILD_DIR) -interaction=nonstopmode $(MAIN).tex || true
	pdflatex -output-directory=$(BUILD_DIR) -interaction=nonstopmode $(MAIN).tex || true
	@if [ -f $(BUILD_DIR)/$(MAIN).pdf ]; then echo "PDF cree: $(BUILD_DIR)/$(MAIN).pdf"; fi

clean:
	rm -rf $(BUILD_DIR)

help:
	@echo "make pdf   - Compiler le rapport"
	@echo "make clean - Nettoyer les fichiers temporaires"
