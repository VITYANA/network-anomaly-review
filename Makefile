TEX := main.tex
SOURCES := $(TEX) preamble.tex $(wildcard sections/*.tex frontmatter/*.tex) refs.bib review.bst

.PHONY: all
all: build/main.pdf

build/main.pdf: $(SOURCES)
	mkdir -p build
	tectonic $(TECTONIC_FLAGS) --outdir build $(TEX)
