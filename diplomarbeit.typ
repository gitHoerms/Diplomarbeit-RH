#import "vorlage.typ": vorlage
#show: vorlage

// Metadaten anpassen. Namen, Projekt und Ergebnisse sind fiktiv.
#let titel = [Planung und Dokumentation eines schulischen Netzwerklabors]
#let autoren = ("Anna Beispiel", "Max Muster", "Samira Demo")
#let schule = [Höhere technische Lehranstalt – Schulname ergänzen]
#let klasse = [5AHIT]
#let schuljahr = [2026/27]
#let betreuung = [Titel, Vorname Nachname]
#let abgabe = [TT.MM.JJJJ]
#let kapitel(titel) = heading(level: 1, numbering: none, titel)

// Deckblatt zählt als Seite 1, die Zahl bleibt unsichtbar.
#page(numbering: none)[
  #align(center)[
    #text(size: 15pt, weight: "bold", schule)
    #v(22mm)
    #text(size: 24pt, weight: "bold")[Diplomarbeit]
    #v(10mm)
    #text(size: 20pt, weight: "bold", titel)
    #v(10mm)
    Beispieldokument – nicht zur unveränderten Abgabe bestimmt
    #v(18mm)
    #text(weight: "bold")[Verfasserinnen und Verfasser]
    #for name in autoren [#name #linebreak()]
    #v(10mm)
    Klasse: #klasse #linebreak()
    Schuljahr: #schuljahr #linebreak()
    Betreuung: #betreuung #linebreak()
    Abgabedatum: #abgabe
  ]
]

#kapitel[Eidesstattliche Erklärung über die Eigenständigkeit der Arbeit]

// Wortlaut der bereitgestellten Erklärung; Auswahl der Variante
// „die vorliegende Diplomarbeit“ statt der individuellen Themenstellung.
Ich erkläre an Eides statt, dass ich die vorliegende Diplomarbeit selbstständig
und ohne fremde Hilfe verfasst, keine anderen als die angegebenen Quellen und
Hilfsmittel benutzt und die den benutzten Quellen wörtlich und inhaltlich
entnommenen Stellen als solche erkenntlich gemacht habe.

#text(weight: "bold")[Ergänzung zur Verwendung KI-basierter Hilfsmittel]

// Redaktionelle Ergänzung, kein Originaltext der hochgeladenen Erklärung.
// Vor Unterzeichnung wahrheitsgemäß ausfüllen und schulisch abstimmen.
Bei der Erstellung dieser Arbeit habe ich folgende KI-basierte Hilfsmittel
verwendet: [Produktname und Version ergänzen]. Der Einsatz erfolgte für
[Zweck und betroffene Kapitel ergänzen]. Die verwendeten Hilfsmittel und
Prompts sind in der KI-Dokumentation im Anhang ausgewiesen. Übernommene
Inhalte sind gekennzeichnet; ihre sachliche Richtigkeit habe ich eigenständig
geprüft.

#v(5mm)
[Ort], am #abgabe
#for name in autoren [
  #block(breakable: false)[
    #v(10mm)
    #line(length: 75mm)
    #linebreak()
    #name – handschriftliche Unterschrift
  ]
]

#pagebreak()
#kapitel[Abstract]

Dieses fiktive Beispiel beschreibt die Planung und Dokumentation eines
Netzwerklabors für den IT-Unterricht. Ziel ist eine nachvollziehbare
Laborstruktur, in der Lernende Konfigurationen erproben und Ergebnisse anhand
festgelegter Prüfschritte dokumentieren können. Das Vorgehen umfasst die
Erhebung der Anforderungen, den Entwurf eines Arbeitsmodells sowie die
Ausarbeitung eines Prüfplans. Als Ergebnis werden eine schematische
Darstellung und beispielhafte Testfälle vorgestellt. Die angeführten
Testergebnisse sind Demonstrationsdaten und stammen nicht aus einer
real durchgeführten Untersuchung.

#text(weight: "bold")[English abstract]

This fictional example presents the planning and documentation of a school
network laboratory. Its objective is a reproducible environment in which
students can practise configuration tasks and document their results using
defined verification steps. The proposed workflow includes requirements
analysis, a workflow model and a test plan. All reported results are
illustrative and do not represent an actual experimental evaluation.

#pagebreak()
#kapitel[Vorwort]

Dieses Dokument ist ein bearbeitbares Beispiel für Aufbau und Gestaltung
einer Diplomarbeit. Das IT-Thema veranschaulicht Überschriften,
Querverweise, Tabellen, Abbildungen und Verzeichnisse. Es ersetzt weder eine
eigene Untersuchung noch die Vorgaben der jeweiligen Schule.

Die fiktive Aufgabenverteilung lautet: Anna Beispiel bearbeitet die
Anforderungen, Max Muster den Entwurf und Samira Demo den Prüfplan.
In einer tatsächlichen Arbeit sind die individuellen Beiträge konkret
und überprüfbar auszuweisen.

#pagebreak()
#outline(title: [Inhaltsverzeichnis], depth: 3)

#pagebreak()
#kapitel[Danksagung]

Wir danken [Name ergänzen] für die fachliche Betreuung und [Institution
ergänzen] für die bereitgestellten Arbeitsmöglichkeiten. Diese Platzhalter
sind durch tatsächliche Angaben zu ersetzen.

#pagebreak()
= Einleitung

== Ausgangssituation

Für dieses fiktive Projekt wird angenommen, dass eine Schule ein eigenes
Netzwerklabor für praktische Übungen einrichten möchte. Lernende sollen
Arbeitsschritte nachvollziehbar dokumentieren und Konfigurationen anhand
festgelegter Kriterien prüfen.

== Zielsetzung und Leitfrage

Die Leitfrage lautet: Wie lässt sich ein schulisches Netzwerklabor so
planen und dokumentieren, dass Übungen nachvollziehbar durchgeführt und
Prüfergebnisse vergleichbar festgehalten werden können?

Geplant sind folgende Ergebnisse:
- eine strukturierte Anforderungsliste,
- ein schematisches Arbeitsmodell,
- ein Prüfplan mit erwarteten Ergebnissen,
- eine Dokumentation des Arbeitsprozesses und der Arbeitszeiten.

== Methodik und Informationsangebote

Das Beispiel folgt dem Ablauf Anforderungen formulieren, Konzept erstellen
und Prüfschritte definieren. Es enthält keine reale Implementierung und
keine empirischen Messergebnisse. Eine Fußnote kann ergänzende Hinweise
aufnehmen.#footnote[
  Diese Fußnote demonstriert die kleinere Schrift und den einfachen
  Zeilenabstand der Formatvorlage.
]

Als weiterführender Webverweis wird die
#link("https://www.bildung.gv.at/course/view.php?id=161")[Website auf bildung.gv.at]
angeführt. Der verlinkte Seiteninhalt wurde für dieses Beispiel nicht
inhaltlich ausgewertet. Hinweise zum Umgang mit KI-basierten Hilfsmitteln
finden sich in der im Quellenverzeichnis genannten Handreichung (Q2).

#pagebreak()
= Hauptteil

== Anforderungen

Für das fiktive Labor werden die Anforderungen in @tab-anforderungen
angenommen. Sie sind Projektannahmen und keine normativen Vorgaben.

#figure(
  table(
    columns: (auto, 1fr, 1fr), inset: 5pt,
    table.header([*ID*], [*Anforderung*], [*Prüfkriterium*]),
    [A1], [Dokumentierte Ausgangskonfiguration], [Konfigurationsstand ist abgelegt.],
    [A2], [Wiederholbarer Übungsablauf], [Eine Anleitung beschreibt alle Schritte.],
    [A3], [Nachvollziehbare Prüfung], [Soll und Ist werden protokolliert.],
  ),
  caption: [Anforderungen an das fiktive Labor; eigene Darstellung.],
) <tab-anforderungen>

== Arbeitsmodell

@abb-arbeitsmodell zeigt den vorgesehenen Arbeitsablauf, keine reale
Netztopologie.

#figure(
  block(width: 100%, stroke: 0.5pt, inset: 12pt)[
    #align(center)[
      Anforderungen erfassen
      #linebreak()
      ↓
      #linebreak()
      Laboraufbau und Konfiguration dokumentieren
      #linebreak()
      ↓
      #linebreak()
      Prüfschritte durchführen und Ergebnisse bewerten
    ]
  ],
  kind: image,
  caption: [Schematisches Arbeitsmodell; eigene Darstellung.],
) <abb-arbeitsmodell>

== Gestaltung der gebundenen Arbeit

Die bereitgestellte Aufnahme in @abb-diplomarbeit zeigt ein schwarzes,
gebundenes Exemplar einer Diplomarbeit in schräger Ansicht auf weißem
Hintergrund. Der Einband trägt die goldfarbene Aufschrift „DIPLOMARBEIT“
und den Untertitel „Teamwork im digitalen Zeitalter“. Die Aufnahme dient
hier als Gestaltungsbeispiel und zeigt nicht das Ergebnis des fiktiven
Netzwerklaborprojekts.

#figure(
  image(
    "bilder/arbeit-hardcover-a4.jpg",
    width: 78%,
    alt: "Schwarze gebundene Diplomarbeit in schräger Ansicht auf weißem Hintergrund. Goldfarbene Aufschrift: DIPLOMARBEIT, darunter Teamwork im digitalen Zeitalter.",
  ),
  caption: [
    Gebundene Diplomarbeit mit schwarzem Einband und goldfarbener
    Beschriftung. Quelle: vom Benutzer bereitgestellte Bilddatei;
    Urheberangabe und Nutzungsrechte vor Veröffentlichung ergänzen.
  ],
) <abb-diplomarbeit>

== Prüfplan und exemplarische Ergebnisse

Alle Ergebnisse in @tab-pruefung sind frei erfunden. Sie illustrieren die
Darstellung eines Prüfprotokolls und sind kein Nachweis realer Projektarbeit.

#figure(
  table(
    columns: (auto, 1fr, 1fr, auto), inset: 5pt,
    table.header([*Test*], [*Soll*], [*Fiktives Ist*], [*Status*]),
    [T1], [Ausgangsstand auffindbar], [Datei im Projektordner vorhanden], [erfüllt],
    [T2], [Übungsschritte vollständig], [Ein Arbeitsschritt fehlt], [offen],
    [T3], [Ergebnisse protokolliert], [Prüfprotokoll angelegt], [erfüllt],
  ),
  caption: [Fiktive Prüfergebnisse zur Demonstration; eigene Darstellung.],
) <tab-pruefung>

== Diskussion

Im konstruierten Beispiel bleibt Anforderung A2 zunächst unvollständig
erfüllt. Aus dem offenen Test T2 wird als nächster Schritt die Ergänzung
der Anleitung abgeleitet. Eine belastbare Aussage zur tatsächlichen
Eignung des Labors wäre erst nach realer Erprobung möglich.

#pagebreak()
= Zusammenfassung

Die Leitfrage wurde durch ein Dokumentationskonzept mit Anforderungsliste,
Arbeitsmodell und Prüfplan bearbeitet. Das Beispiel zeigt, wie sich
Anforderungen auf konkrete Prüfschritte beziehen lassen. Ein realer
Wirksamkeitsnachweis wurde nicht erbracht.

Für eine tatsächliche Diplomarbeit wären der Laboraufbau umzusetzen, die
Prüfungen durchzuführen und die Ergebnisse durch Belege zu dokumentieren.
Der Ausblick umfasst die Erprobung mit mehreren Gruppen und die
Überarbeitung der Anleitung anhand dokumentierter Rückmeldungen.

#pagebreak()
#kapitel[Literatur- und Quellenverzeichnis]

/Q1 – Erklärungsvorlage: „Eidesstattliche Erklärung“, aus der Reihe
„Erstellung einer Diplomarbeit – Durchführung / Gliederung einer Diplomarbeit
und formale Vorgaben“. Vom Benutzer bereitgestellte PDF-Datei,
eine Seite, ohne Datumsangabe. Website im Dokument: diplomarbeiten-bbs.at.

/Q2 – KI-Handreichung: Bundesministerium für Bildung, Wissenschaft und
Forschung (2023): _Die Verwendung KI-basierter Tools beim Erstellen
abschließender Arbeiten – Potenziale, Risiken und beurteilungsrelevante
Aspekte._ Stand: 14.11.2023. In der vorausgehenden Bearbeitung am 10.11.2026
über folgende Fundstelle eingesehen:
#link("https://www.diplomarbeiten-bbs.at/sites/default/files/Handreichung-Verwendung-KI-basierter-Tools.pdf")[Handreichung auf diplomarbeiten-bbs.at].

/Q3 – Ergänzender Webverweis: #link("https://www.bildung.gv.at/course/view.php?id=161")[Website auf bildung.gv.at].
URL auf Wunsch des Benutzers aufgenommen. Der Seiteninhalt war beim
Abrufversuch am 11.11.2026 nicht zugänglich und wurde nicht ausgewertet.

/Q4 – Bildquelle: Vom Benutzer bereitgestellte Datei
#raw("arbeit-hardcover-a4.jpg"), erhalten am 11.11.2026.
Urheberin oder Urheber sowie ursprüngliche Fundstelle sind nicht angegeben.
Vor Veröffentlichung sind Herkunft und Nutzungsrechte zu klären.

/Q5 – KI-Unterstützung: Perplexity, KI-Assistent; Modell- beziehungsweise
Produktversion nicht ausgewiesen. Erstellung und Überarbeitung dieses
Typst-Musters im November 2026. Einsatzbereiche und Dokumentationshinweise
stehen im Anhang.

#pagebreak()
#kapitel[Abbildungs-, Tabellen- und Abkürzungsverzeichnis]

// Automatische Verzeichnisse: Bild und schematische Abbildung werden erfasst.
#outline(title: [Abbildungsverzeichnis], target: figure.where(kind: image))
#v(5mm)
#outline(title: [Tabellenverzeichnis], target: figure.where(kind: table))
#v(5mm)
#heading(level: 2, numbering: none)[Abkürzungsverzeichnis]

#table(
  columns: (auto, 1fr), inset: 5pt,
  table.header([*Abkürzung*], [*Bedeutung*]),
  [BMBWF], [Bundesministerium für Bildung, Wissenschaft und Forschung],
  [IT], [Informationstechnologie],
  [KI], [Künstliche Intelligenz],
)

#pagebreak()
#kapitel[Begleitprotokoll]

#heading(level: 2, numbering: none)[Arbeitsverlauf]

Die folgenden Zeilen sind Platzhalter für die tatsächlichen Tätigkeiten.
Beiträge, Hilfsmittel und Ergebnisse sind je Person nachvollziehbar
festzuhalten. Die Beispiele bestätigen keine real erbrachte Arbeit.

#table(
  columns: (auto, auto, 1fr), inset: 5pt,
  table.header([*Datum*], [*Person*], [*Tätigkeit, Hilfsmittel und Ergebnis*]),
  [TT.MM.JJJJ], [Name], [Anforderungen besprochen; Ergebnis und offene Punkte ergänzen.],
  [TT.MM.JJJJ], [Name], [Arbeitsmodell erstellt; Hilfsmittel und Ergebnis ergänzen.],
  [TT.MM.JJJJ], [Name], [Prüfplan überarbeitet; nächste Schritte ergänzen.],
)

#heading(level: 2, numbering: none)[Arbeitszeiterfassung]

Beginn und Ende werden als Uhrzeit angegeben. Die Pause wird in Minuten,
die Nettoarbeitszeit in Dezimalstunden eingetragen. Die Berechnung erfolgt
in dieser Vorlage manuell. Beispiel: 08:00 bis 10:30 mit 30 Minuten Pause
ergibt 2,00 Stunden. Gemeinsame Arbeitszeiten werden je Person erfasst.

#figure(
  table(
    columns: (1fr, 1fr, 0.7fr, 0.7fr, 0.7fr, 0.75fr, 1.8fr),
    inset: 3pt,
    stroke: 0.5pt,
    table.header(
      [*Datum*], [*Person*], [*Beginn*], [*Ende*],
      [*Pause* #linebreak() min], [*Netto* #linebreak() h],
      [*Tätigkeit / Ergebnis*],
    ),
    [TT.MM.JJJJ], [Name], [–], [–], [–], [–], [Tätigkeit ergänzen.],
    [TT.MM.JJJJ], [Name], [–], [–], [–], [–], [Tätigkeit ergänzen.],
    [TT.MM.JJJJ], [Name], [–], [–], [–], [–], [Tätigkeit ergänzen.],
    [TT.MM.JJJJ], [Name], [–], [–], [–], [–], [Tätigkeit ergänzen.],
    [TT.MM.JJJJ], [Name], [–], [–], [–], [–], [Tätigkeit ergänzen.],
    [TT.MM.JJJJ], [Name], [–], [–], [–], [–], [Tätigkeit ergänzen.],
    table.cell(colspan: 5)[*Gesamtarbeitszeit*], [–], [Summe der Personenstunden],
  ),
  caption: [Arbeitszeiterfassung; auszufüllende Vorlage für tatsächliche Einträge.],
) <tab-arbeitszeiten>

#heading(level: 2, numbering: none)[Zusammenfassung je Teammitglied]

#table(
  columns: (1fr, 1fr, 2fr), inset: 5pt,
  table.header([*Person*], [*Gesamtzeit in h*], [*Arbeitsschwerpunkt*]),
  [Anna Beispiel], [–], [Anforderungen],
  [Max Muster], [–], [Entwurf],
  [Samira Demo], [–], [Prüfplan],
)

#pagebreak()
#kapitel[Anhang]

#heading(level: 2, numbering: none)[A – Ergänzende Projektunterlagen]

Hier können Konfigurationsdateien, ausführliche Prüfprotokolle und weitere
Belege eingefügt werden. Jede Anlage erhält einen eindeutigen Titel und
einen Bezug zum Haupttext. Personenbezogene Daten und Zugangsdaten sind
vor einer Veröffentlichung zu prüfen und gegebenenfalls zu entfernen.

#heading(level: 2, numbering: none)[B – Dokumentation der KI-Unterstützung]

Dieses Musterdokument wurde mit Unterstützung von Perplexity erstellt.
Die folgenden Angaben beschreiben den Entstehungskontext des Musters und
ersetzen nicht die Dokumentation der eigenen Diplomarbeit.

/Zeitraum: 10.–11.11.2026.
/Tool: Perplexity; technische Produktversion nicht ausgewiesen.
/Einsatzgebiet: Formatvorlage, Gliederung, fiktive Beispieltexte,
Bildbeschreibung, Linksyntax und Tabellen zur Arbeitszeiterfassung.
/Betroffene Teile: Gesamtes Beispieldokument und Formatvorlage.
/Ausgangsmaterial: Nutzeranforderungen, Erklärungsvorlage als PDF und die
bereitgestellte Bilddatei. Erklärungstext aus der PDF übernommen;
KI-Ergänzung gesondert gekennzeichnet.

#text(weight: "bold")[Zusammenfassung der Arbeitsaufträge]

+ Typst-Vorlage mit 12-pt-Serifenschrift, Blocksatz, Silbentrennung,
  1,5-fachem Zeilenabstand und fortlaufender Nummerierung erstellen.
+ Vollständiges Beispieldokument nach vorgegebener Diplomarbeitsgliederung
  erstellen und den Erklärungstext aus der bereitgestellten PDF verwenden.
+ Bereitgestelltes Bild mit Beschreibung einfügen, Abbildungsverzeichnis
  erstellen, die angegebene Website verlinken und Arbeitszeiten erfassen.
+ Alle Quelldateien einschließlich Bild als vollständiges Paket bereitstellen.

Diese Liste ist eine Zusammenfassung, kein vollständiges Promptprotokoll.
Für die eigene Arbeit sind die relevanten Originalprompts, übernommenen
Ausgaben, Änderungen und Prüfungsschritte zu dokumentieren.

/Prüfstatus: Die Quelldateien und Bilddatei wurden in das Paket aufgenommen.
Eine Typst-Kompilierung wurde in dieser Umgebung nicht durchgeführt.
Die fachliche Prüfung, Layoutkontrolle und Freigabe durch die tatsächlichen
Verfasserinnen und Verfasser stehen noch aus.
