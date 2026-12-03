PDF_DIR=output/pdf
JOB=Automorphisms_of_blowups_codimension_at_least_three
PDF=$(PDF_DIR)/$(JOB).pdf
TEX=codimension_three_automorphisms.tex

.PHONY: all clean

all: $(PDF)

$(PDF): $(TEX)
	mkdir -p $(PDF_DIR)
	latexmk -pdf -interaction=nonstopmode -halt-on-error -jobname=$(JOB) -outdir=$(PDF_DIR) $(TEX)

clean:
	latexmk -c -jobname=$(JOB) -outdir=$(PDF_DIR) $(TEX)
