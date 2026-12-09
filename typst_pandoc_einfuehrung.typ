#set page(paper: "a4", margin: 2cm, numbering: "1")
#set text(lang: "de", size: 11pt)
#set heading(numbering: "1.")
#show raw.where(block: true): it => block(fill: luma(240), inset: 8pt, radius: 3pt, width: 100%, it)

#align(center)[
  #text(size: 20pt, weight: "bold")[Kurzeinführung: Typst und Pandoc] \
  #text(size: 10pt)[Stand: 02.12.2026]
]

#outline(depth: 2)

= Überblick
Typst ist ein Textsatzsystem mit eigener Auszeichnungssprache und CLI-Compiler. Pandoc wandelt Markdown in andere Formate um, auch in Typst-Quelltext. Mit `--pdf-engine=typst` erzeugt Pandoc daraus direkt ein PDF.

= Typst: Grundsyntax
Typst kennt drei Modi:
- *Markup* (Standard): `= Titel` ist eine Überschrift, `== Unterkapitel` die zweite Ebene. Dazu kommen `*fett*`, `_kursiv_`, `- Liste` und `+ nummerierte Liste`.
- *Code* beginnt mit `#`, z. B. `#let`, `#set`, `#show` oder `#image("bild.png")`.
- *Math* steht zwischen Dollarzeichen.

`set`-Regeln legen Standardwerte fest, `show`-Regeln ändern die Darstellung von Elementen.

```typst
#set page(paper: "a4", margin: 2cm)
#set text(lang: "de", size: 11pt)
= Titel
Ein *Beispiel* mit #emph[Funktion].
```

= Dokumente verschachteln
- `#include "kapitel.typ"` fügt den Inhalt einer Datei ein (Absätze, Tabellen, Bilder). Funktionen, Variablen sowie `set`- und `show`-Regeln daraus wirken nicht auf den Rest des Dokuments.
- `#import "datei.typ": funktion` lädt Funktionen, Variablen und Templates. Mit `: *` importierst du alles.

Imports werden nicht vererbt. Eine eingebundene Datei kennt die Imports der Hauptdatei nicht und meldet sonst „unknown variable". Lösung: eine gemeinsame Datei, die jede Datei importiert.

```typst
// prelude.typ
#import "@preview/paket:0.1.0"
#let meine-funktion(x) = [*#x*]

// main.typ
#import "prelude.typ": *
#set text(lang: "de")
#include "kapitel1.typ"
#include "kapitel2.typ"

// kapitel1.typ
#import "prelude.typ": *
= Kapitel 1
#meine-funktion("Hallo")
```

Gemeinsames Layout legst du als Template-Funktion in `style.typ` ab. Die Hauptdatei importiert sie und wendet sie mit `#show: template` an.

Es gibt keinen Wildcard-Import wie `import "ordner/*.typ"`. Als Workaround erzeugst du eine Dateiliste per Skript und bindest sie in einer Schleife ein. Pakete aus Typst Universe lädst du mit `#import "@preview/name:1.0.0"`.

= Typst kompilieren
```bash
typst compile main.typ              # erzeugt main.pdf
typst compile pfad/in.typ out.pdf   # Ausgabepfad festlegen
typst watch main.typ                # Neukompilierung bei Änderungen
typst compile --font-path fonts/ main.typ
```

= Pandoc: Markdown umwandeln
Das Zielformat bestimmt Pandoc aus der Endung von `-o` oder aus `-t`.

```bash
# Markdown -> PDF über Typst
pandoc in.md --pdf-engine=typst -o out.pdf

# Markdown -> Typst-Quelltext
pandoc in.md -t typst -o out.typ
typst compile out.typ

# per Pipe ohne Zwischendatei
pandoc main.md --from markdown+raw_attribute --to typst --output - | typst compile - main.pdf
```

== Template und Metadaten
```bash
pandoc --print-default-template=typst > template.typ
pandoc in.md --pdf-engine=typst --template=template.typ \
  --metadata-file=metadata.yaml -o out.pdf
```
Mehrere Markdown-Dateien gibst du nacheinander an, z. B. `*.md`. Liegen Templates oder Bilder außerhalb des Arbeitsverzeichnisses:

```bash
pandoc in.md --pdf-engine=typst --pdf-engine-opt=--root=/pfad/zum/projekt -o out.pdf
```

== Typst-Code in Markdown
Mit der Erweiterung `raw_attribute` kennzeichnest du Typst-Code in Markdown mit `{=typst}`. Pandoc reicht ihn unverändert weiter. Rufe Pandoc dafür mit `--from markdown+raw_attribute` auf.

== Mehrere Markdown-Dateien einbinden
Das GitHub-Projekt `pandoc-typst-template` liefert einen Lua-Filter `include-files.lua`, der Dateien über einen Block `{.include}` einbindet.

== Andere Zielformate
Endungen wie `.html`, `.docx` oder `.epub` erkennt Pandoc automatisch. Das wurde nicht eigens geprüft; siehe Pandoc-Handbuch.

= Hinweis zu Schriften
Das Standard-Template kann an fehlenden Schriften scheitern (gemeldet für Typst 0.15.0 mit Pandoc 3.1.3). Gib dann `--font-path` an oder passe die Schrift im Template an.

= Quellen
- #link("https://typst.app/open-source/")[typst.app/open-source]
- #link("https://crates.io/crates/typst-cli")[crates.io: typst-cli]
- #link("https://imaginarytext.ca/posts/2024/pandoc-typst-tutorial/")[imaginarytext.ca: Pandoc und Typst]
- #link("https://slhck.info/software/2025/10/25/typst-pdf-generation-xelatex-alternative.html")[slhck.info: Typst mit Pandoc]
- #link("https://ipetkov.dev/blog/markdown-to-pdf-pipeline/")[ipetkov.dev: Markdown-to-PDF-Pipeline]
- #link("https://forum.typst.app/t/should-i-include-or-import-a-function/8749")[Typst Forum: include vs. import]
- #link("https://forum.typst.app/t/using-include-for-multiple-chapters-breaks-linking-and-commands/9858")[Typst Forum: include und Kapitel]
- #link("https://forum.typst.app/t/best-practices-for-working-with-longer-documents/1228")[Typst Forum: lange Dokumente]
- #link("https://forum.typst.app/t/typst-markdown-via-pandoc/2895")[Typst Forum: Markdown via Pandoc]
- #link("https://github.com/andyburri/pandoc-typst-template")[GitHub: pandoc-typst-template]
- #link("https://publish.obsidian.md/lassebischoff/Convert+Markdown+to+PDF+using+Typst+via+Pandoc")[Fieldnotes: Schriftproblem]
