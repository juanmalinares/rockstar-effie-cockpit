#!/bin/bash
# publish.sh — actualiza el cockpit de Rockstar-Effie en GitHub Pages.
# Copia el HTML fuente del vault a index.html, hace commit y push a main.
# Uso:  bash publish.sh
set -eu

PROJECT="/Users/juanmalinares/Offline_experiments/Pont Lab/Pont Labs Work /Claude Code Projects/Rockstar-Effie | Springtime Cockpit"
VAULT="/Users/juanmalinares/Library/CloudStorage/GoogleDrive-jbeatnik501@gmail.com/My Drive/AI OS/Vault/20-Work/JML/Springtime/Rockstar-Effie"
SRC="$VAULT/Rockstar-Effie_cockpit.html"

cd "$PROJECT"

# 1) Traer la fuente del vault al artefacto publicable
cp "$SRC" "$PROJECT/index.html"

# 2) Commit + push (no falla si no hay cambios)
git add -A
if git commit -q -m "Actualiza cockpit Rockstar-Effie ($(date '+%Y-%m-%d %H:%M:%S'))"; then
  git push -q origin main
  echo "✓ Publicado en https://juanmalinares.github.io/rockstar-effie-cockpit/"
else
  echo "= Sin cambios; nada que publicar."
fi
