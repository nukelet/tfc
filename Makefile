# Build the report. Needs a TeX Live with abnTeX2 on PATH (see flake.nix),
# or point LATEXMK at one: make LATEXMK=/nix/store/...-texlive-.../bin/latexmk
LATEXMK ?= latexmk
MAIN    := relatorio
SOURCES := $(wildcard *.tex) $(wildcard *.bib) unicamp.sty $(wildcard eps/*.eps)

.PHONY: all pdf watch clean distclean

all: pdf

pdf: $(MAIN).pdf

$(MAIN).pdf: $(SOURCES)
	$(LATEXMK) -pdf -interaction=nonstopmode -halt-on-error $(MAIN).tex

watch:
	$(LATEXMK) -pdf -pvc -interaction=nonstopmode $(MAIN).tex

clean:
	$(LATEXMK) -c $(MAIN).tex
	rm -f *.aux $(MAIN).bbl $(MAIN).brf

distclean: clean
	$(LATEXMK) -C $(MAIN).tex
