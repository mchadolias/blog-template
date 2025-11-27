# Makefile for LaTeX Blog Compilation

# Variables
DOCUMENT = blog
TEST_DOCUMENT = test_blog
LATEX = pdflatex -interaction=nonstopmode -halt-on-error
BIBTEX = bibtex
RM = rm -f

# Default target
all: $(DOCUMENT).pdf

# Main PDF compilation
$(DOCUMENT).pdf: $(DOCUMENT).tex
	@echo "🔧 Compiling $(DOCUMENT).tex..."
	$(LATEX) $(DOCUMENT).tex
	@# Run bibtex if .aux file exists and has citations
	@if [ -f $(DOCUMENT).aux ] && grep -q "citation" $(DOCUMENT).aux; then \
		echo "📚 Running bibtex..."; \
		$(BIBTEX) $(DOCUMENT); \
		$(LATEX) $(DOCUMENT).tex; \
	fi
	@# Second compilation for proper references
	@echo "🔄 Second compilation for references..."
	$(LATEX) $(DOCUMENT).tex
	@echo "✅ Compilation complete: $(DOCUMENT).pdf"

# Test document compilation
$(TEST_DOCUMENT).pdf: $(TEST_DOCUMENT).tex
	@echo "🧪 Compiling test document..."
	$(LATEX) $(TEST_DOCUMENT).tex
	$(LATEX) $(TEST_DOCUMENT).tex  # Second pass for references
	@echo "✅ Test compilation complete: $(TEST_DOCUMENT).pdf"

# Fast compilation (single pass, good for drafts)
fast: $(DOCUMENT).tex
	@echo "⚡ Fast compilation..."
	$(LATEX) $(DOCUMENT).tex
	@echo "📄 Draft version ready"

# CI-optimized compilation using test document
ci: $(TEST_DOCUMENT).pdf
	@echo "✅ CI test passed - template compiles correctly"

# Quick test compilation (single pass)
test: $(TEST_DOCUMENT).tex
	@echo "🧪 Running quick test..."
	@# Clean first
	@$(RM) $(TEST_DOCUMENT).pdf *.aux *.log 2>/dev/null || true
	@# Single compilation pass
	$(LATEX) $(TEST_DOCUMENT).tex
	@# Validate PDF was created
	@if [ ! -f $(TEST_DOCUMENT).pdf ]; then \
		echo "❌ Test compilation failed"; \
		exit 1; \
	else \
		echo "✅ Test compilation successful"; \
		ls -lh $(TEST_DOCUMENT).pdf; \
	fi

# Comprehensive test (full compilation of both documents)
test-all: test $(DOCUMENT).pdf
	@echo "🎉 All tests passed!"
	@echo "📊 Results:"
	@ls -lh *.pdf

# Clean auxiliary files
clean:
	@echo "🧹 Cleaning auxiliary files..."
	$(RM) *.aux *.log *.out *.toc *.lof *.lot
	$(RM) *.bbl *.blg *.brf
	$(RM) *.nav *.snm *.vrb
	$(RM) *.fls *.fdb_latexmk
	$(RM) *.synctex.gz

# Deep clean (removes PDFs too)
distclean: clean
	@echo "🗑️  Removing PDFs..."
	$(RM) $(DOCUMENT).pdf $(TEST_DOCUMENT).pdf

# Watch and auto-compile (requires inotifywait on Linux)
watch:
	@echo "👀 Watching for changes in .tex files..."
	@while inotifywait -e modify *.tex; do \
		echo "🔄 Change detected, recompiling..."; \
		$(MAKE) fast; \
	done

# Help target
help:
	@echo "Available targets:"
	@echo "  all       - Compile main PDF (default)"
	@echo "  fast      - Fast single-pass compilation"
	@echo "  ci        - CI-optimized test compilation"
	@echo "  test      - Quick test compilation"
	@echo "  test-all  - Comprehensive test of all documents"
	@echo "  clean     - Remove auxiliary files"
	@echo "  distclean - Remove all generated files including PDFs"
	@echo "  watch     - Watch for changes and auto-compile (Linux)"
	@echo "  help      - Show this help message"

.PHONY: all fast ci test test-all clean distclean watch help