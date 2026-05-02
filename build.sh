#!/bin/bash
# Build script for Horizontal Syndicalism Under Shari'ah
# Regenerates DOCX/PDF outputs from the Markdown source files

set -e

mkdir -p published

echo "Building DOCX outputs..."

# Individual files
pandoc docs/01_Manifesto.md -o published/01_Manifesto.docx
pandoc docs/02_Framework.md -o published/02_Framework.docx
pandoc docs/03_Appendix.md -o published/03_Appendix.docx
pandoc docs/04_Sources.md -o published/04_Sources.docx

# Consolidated master
pandoc 00_Master.md -o published/00_Master.docx

echo "Building PDF outputs..."
# Requires LaTeX (texlive) or wkhtmltopdf
pandoc 00_Master.md -o published/00_Master.pdf 2>/dev/null || echo "  (PDF skipped — install texlive or wkhtmltopdf)"

echo "Building HTML preview..."
pandoc 00_Master.md -o published/00_Master.html --standalone --toc --toc-depth=3

echo "Done. Outputs in published/"
