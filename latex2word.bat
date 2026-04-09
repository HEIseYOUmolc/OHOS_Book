@echo off
setlocal
chcp 65001 >nul

REM Convert LaTeX to DOCX with Pandoc
pandoc -s main.tex ^
    --filter pandoc-crossref ^
    --bibliography ref/refs.bib ^
    --citeproc --csl china-national-standard-gb-t-7714-2015-numeric.csl ^
    --metadata-file pandoc-crossref.yaml ^
    --reference-doc template.docx ^
    -o out.docx

if errorlevel 1 (
    echo Conversion failed. Check the Pandoc output or close out.docx if it is open.
    pause
    exit /b 1
)

echo Convert: out.docx

del /q *.aux 2>nul
del /q *.idx 2>nul
del /q *.glo 2>nul
del /q *.hd  2>nul
del /q *.log 2>nul
del /q *.out 2>nul
del /q *.bcf 2>nul
del /q *.blg 2>nul
del /q *.bbl 2>nul
del /q *.run.xml 2>nul
del /q *.synctex.gz 2>nul

echo clean over
pause
