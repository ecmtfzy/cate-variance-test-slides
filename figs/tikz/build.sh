#!/usr/bin/env bash
# Build the three slide algorithm figures: compile TikZ -> PDF, then convert
# PDF -> SVG and copy into slides/figs/ (where slides.qmd reads them).
#
# Per .claude/rules/verification-protocol.md, browsers cannot display PDF
# images inline; SVG is the right vector format for HTML/Quarto slides.
#
# Usage:  bash slides/figs/tikz/build.sh
# Run from anywhere; the script cd's into its own directory.

set -euo pipefail
cd "$(dirname "$0")"

FIGS=("williamson_basic" "naive_split_crossfit" "ifss_schematic")

for name in "${FIGS[@]}"; do
  echo "--> building $name"
  xelatex -interaction=nonstopmode "${name}.tex" >/dev/null
  pdftocairo -svg "${name}.pdf" "../${name}.svg"
done

# tidy aux files
rm -f *.aux *.log *.out

echo "OK -- 3 SVGs written to slides/figs/"
