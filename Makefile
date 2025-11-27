# Makefile for LaTeX Blog Compilation

# Variables
DOCUMENT = blog
LATEX = pdflatex -interaction=nonstopmode  
BIBTEX = bibtex
RM = rm -f

# Default target
all: $(DOCUMENT).pdf

# Main PDF compilation
$(DOCUMENT).pdf: $(DOCUMENT).tex
	@echo "Compiling $(DOCUMENT).tex..."
	$(LATEX) $(DOCUMENT).tex
	@# Run bibtex if .aux file exists and has citations
	@if [ -f $(DOCUMENT).aux ] && grep -q "citation" $(DOCUMENT).aux; then \
		echo "Running bibtex..."; \
		$(BIBTEX) $(DOCUMENT); \
		$(LATEX) $(DOCUMENT).tex; \
	fi
	@# Second compilation for proper references
	$(LATEX) $(DOCUMENT).tex
	@echo "Compilation complete: $(DOCUMENT).pdf"

# Fast compilation (single pass, good for drafts)
fast: $(DOCUMENT).tex
	@echo "Fast compilation..."
	$(LATEX) $(DOCUMENT).tex
	@echo "Draft version ready"

# Clean auxiliary files
clean:
	@echo "Cleaning auxiliary files..."
	$(RM) *.aux *.log *.out *.toc *.lof *.lot
	$(RM) *.bbl *.blg *.brf
	$(RM) *.nav *.snm *.vrb
	$(RM) *.fls *.fdb_latexmk
	$(RM) *.synctex.gz
	$(RM) *.pdf

# Deep clean (removes PDF too)
distclean: clean
	@echo "Removing PDF..."
	$(RM) $(DOCUMENT).pdf

# Watch and auto-compile (requires inotifywait on Linux)
watch:
	@echo "Watching for changes in .tex files..."
	@while inotifywait -e modify *.tex; do \
		echo "Change detected, recompiling..."; \
		$(MAKE) fast; \
	done

# Help target
help:
	@echo "Available targets:"
	@echo "  all       - Compile complete PDF (default)"
	@echo "  fast      - Fast single-pass compilation"
	@echo "  clean     - Remove auxiliary files"
	@echo "  distclean - Remove all generated files including PDF"
	@echo "  watch     - Watch for changes and auto-compile (Linux)"
	@echo "  help      - Show this help message"

.PHONY: all fast clean distclean watch help