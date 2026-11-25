#!/usr/bin/env bash
# Baut den Upload-Ordner fuer teamtag.digitales-und-bildung.de neu auf.
# Aufruf aus dem Projektordner:  bash veroeffentlichung/aktualisieren.sh
set -euo pipefail
cd "$(dirname "$0")/.."
ZIEL="veroeffentlichung/upload"
rm -rf "$ZIEL"
mkdir -p "$ZIEL/material"

cp index-team.html wf1-*.html wf2-*.html wf3-*.html wf4-*.html favicon.ico "$ZIEL/"
cp material/*.html "$ZIEL/material/"
cp veroeffentlichung/htaccess "$ZIEL/.htaccess"

# Pruefung: keine Cloudflare-Reste, alle lokalen Links vorhanden
if grep -rl "cdn-cgi" "$ZIEL" >/dev/null; then
  echo "FEHLER: Cloudflare-E-Mail-Verschleierung gefunden:"; grep -rl "cdn-cgi" "$ZIEL"; exit 1
fi
fehler=0
for f in "$ZIEL"/*.html "$ZIEL"/material/*.html; do
  dir=$(dirname "$f")
  for link in $(grep -oE '(href|src)="[^"#]+' "$f" | sed -E 's/^(href|src)="//' | grep -vE '^[a-z]+:' | sort -u); do
    case "$link" in /*) pfad="$ZIEL$link" ;; *) pfad="$dir/$link" ;; esac
    [ -e "$pfad" ] || { echo "Fehlender Link in $f: $link"; fehler=1; }
  done
done
[ $fehler -eq 0 ] && echo "OK: $(find "$ZIEL" -type f | wc -l) Dateien in $ZIEL bereit zum Upload."
exit $fehler
