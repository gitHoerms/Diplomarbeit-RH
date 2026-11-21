# Diplomarbeit – vollständiges Typst-Beispielpaket

## Start
- Lokal: Im entpackten Projektordner `typst compile diplomarbeit.typ` ausführen.
- Typst-Webapp: Neues Projekt anlegen und diplomarbeit.typ, vorlage.typ sowie den Ordner bilder mit dem enthaltenen JPG hochladen. diplomarbeit.typ ist die Hauptdatei.

## Enthalten
- Vollständige Gliederung vom Deckblatt bis zum Anhang
- Zentrale Formatvorlage: A4, Standardränder, 12 pt Serifenschrift, Blocksatz, deutsche Silbentrennung, 18 pt Grundlinienabstand
- Nummerierte Überschriften, Fußnoten und fortlaufende Seitenzahlen
- Originalbild arbeit-hardcover-a4.jpg, eingebunden mit Beschreibung und Bildunterschrift
- Automatisches Inhalts-, Abbildungs- und Tabellenverzeichnis
- Anklickbarer Link https://www.bildung.gv.at/course/view.php?id=161
- Begleitprotokoll, Arbeitszeittabelle und Zusammenfassung je Person
- Quellenverzeichnis, Abkürzungsverzeichnis und KI-Dokumentationshinweise

## Vor Verwendung anpassen
- Metadaten am Anfang von diplomarbeit.typ ersetzen.
- Fiktive Inhalte und Ergebnisse durch die eigene Arbeit ersetzen.
- Erklärung und KI-Angaben wahrheitsgemäß ausfüllen, mit der Schule abstimmen und handschriftlich unterschreiben.
- Bildrechte und vollständige Bildquelle ergänzen; der Upload allein belegt keine Veröffentlichungsrechte.
- Arbeitszeiten manuell berechnen und eintragen. Es gibt keine automatische Summierung.
- Deckblatt zählt als Seite 1, aber ohne gedruckte Zahl. Danach fortlaufend ab 2.
- Sternchen der ursprünglichen Gliederung werden nicht als Teil der Überschriften gedruckt.
- Schrift-Fallbacks: Times New Roman, Georgia, Libertinus Serif, New Computer Modern.

## Prüfstatus
Dateien und Bildreferenz sind vorhanden; das ZIP wurde auf Integrität geprüft.
Eine Kompilierung war hier mangels Typst-Compiler nicht möglich. Ein PDF ist daher nicht enthalten.

## Quellen
- Vom Benutzer bereitgestellte Eidesstattliche-Erklaerung.pdf, S. 1.
- Vom Benutzer bereitgestellte arbeit-hardcover-a4.jpg (Originaldatei im Paket).
- BMBWF: Die Verwendung KI-basierter Tools beim Erstellen abschließender Arbeiten, Stand 14.11.2023:
  https://www.diplomarbeiten-bbs.at/sites/default/files/Handreichung-Verwendung-KI-basierter-Tools.pdf
- Typst-Dokumentation (in der vorausgehenden Bearbeitung konsultiert):
  https://typst.app/docs/reference/model/figure/
  https://typst.app/docs/reference/model/link/
