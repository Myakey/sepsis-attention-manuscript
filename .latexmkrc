# Same settings as VS Code, so building from the terminal gives the same result:
#   latexmk main.tex      -> build/main.pdf
#   latexmk -c            -> clean aux files
$pdf_mode = 1;            # pdflatex  (use 4 for lualatex, 5 for xelatex)
$out_dir  = 'build';
$synctex  = 1;
@default_files = ('main.tex');
