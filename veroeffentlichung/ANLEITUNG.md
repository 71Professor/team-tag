# Veröffentlichung: teamtag.digitales-und-bildung.de (all-inkl.com)

## Inhalt

- `upload/`: genau diese Dateien kommen auf den Server (Inhalt des Ordners, nicht den Ordner selbst)
- `aktualisieren.sh`: baut `upload/` aus den aktuellen Projektdateien neu und prüft alle lokalen Links
- `htaccess`: Vorlage für `upload/.htaccess` (Startseite `index-team.html`, HTTPS-Weiterleitung, UTF-8)

## Einmalig im KAS (kas.all-inkl.com) einrichten

1. **Subdomain anlegen:** Domain → `digitales-und-bildung.de` → Subdomain `teamtag` hinzufügen.
   Als Zielverzeichnis z. B. `/teamtag/` angeben.
2. **SSL aktivieren:** Bei der Subdomain „SSL-Schutz“ → Let's Encrypt einschalten.
   Erst danach greift die HTTPS-Weiterleitung aus der `.htaccess` ohne Zertifikatsfehler.
3. **FTP-Zugang:** Den vorhandenen FTP-Hauptzugang verwenden oder unter „FTP“ einen eigenen
   Zugang nur für `/teamtag/` anlegen.

## Hochladen

1. Im Projektordner ausführen: `bash veroeffentlichung/aktualisieren.sh`
2. Mit FileZilla (Server: `w0xxxxxx.kasserver.com`, siehe KAS → FTP) verbinden.
3. Den **Inhalt** von `veroeffentlichung/upload/` in das Zielverzeichnis `/teamtag/` hochladen.
   Versteckte Dateien einblenden, damit die `.htaccess` mitkommt
   (FileZilla: Server → Anzeige versteckter Dateien erzwingen).
4. Testen: https://teamtag.digitales-und-bildung.de

## Bewusst NICHT enthalten

`booklet*.html`, `*.docx`, `pseudo-formular.html`, `handout/`, `avatare/`, `pixelchen/`,
Markdown-Notizen. Diese Dateien werden von den Webseiten nicht verlinkt.
Bei Bedarf in `aktualisieren.sh` ergänzen.
