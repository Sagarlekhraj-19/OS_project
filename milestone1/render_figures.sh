#!/usr/bin/env bash
# Render every Mermaid source in figures_src/ to a PNG in figures/
# Requires mermaid-cli:  npm install -g @mermaid-js/mermaid-cli
set -euo pipefail
cd "$(dirname "$0")"
mkdir -p figures
for f in figures_src/*.mmd; do
    base=$(basename "$f" .mmd)
    echo "rendering $base ..."
    mmdc -i "$f" -o "figures/${base}.png" \
         -p puppeteer.json -b white -w 2000 --scale 2
done
echo "done. rendered files:"
ls -1 figures/
