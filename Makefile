# Rules for compiling the PDF from the LaTeX sources and displaying the output

# Document entry points. Shared fragments live under tex/ and must not be
# compiled as standalone PDFs.
TEX = bibliography.tex cv-long.tex cv-one-page.tex
SHARED_TEX = $(wildcard tex/*.tex)
PDF = $(patsubst %.tex,%.pdf,$(TEX))

# Rules for building, opening, and cleaning the PDF output
all: $(PDF)

%.pdf: %.tex $(SHARED_TEX)
	tectonic -X compile $<

check-pages: all
	python3 scripts/check_pdf_pages.py

clean:
	rm -f $(PDF)

.PHONY: all check-pages clean
