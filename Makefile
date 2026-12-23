.PHONY: all clean
all:
	latexmk -pdf -interaction=nonstopmode -halt-on-error pentapeptide_msm_report.tex
clean:
	latexmk -c pentapeptide_msm_report.tex
