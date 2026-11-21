// Zentrale Formatvorlage
#let vorlage(body) = {
  set page(paper: "a4", numbering: "1", number-align: center + bottom)
  // Kein margin-Parameter: Standardseitenränder bleiben erhalten.
  set text(font: ("Times New Roman", "Georgia", "Libertinus Serif", "New Computer Modern"),
    size: 12pt, lang: "de", region: "AT", hyphenate: true,
    top-edge: 0.8em, bottom-edge: -0.2em)
  // 0.8em + 0.2em + 0.5em = 18pt Grundlinienabstand bei 12pt.
  set par(justify: true, leading: 0.5em, spacing: 0.75em)
  set heading(numbering: "1.1")
  show heading: set text(weight: "bold")
  show heading: set par(justify: false, leading: 0.2em)
  show heading: set block(above: 1.5em, below: 0.7em)
  show heading.where(level: 1): set text(size: 16pt)
  show heading.where(level: 2): set text(size: 14pt)
  show heading.where(level: 3): set text(size: 12pt)
  set list(tight: false, spacing: 0.4em)
  set enum(tight: false, spacing: 0.4em)
  show list: set block(above: 0.8em, below: 0.8em)
  show enum: set block(above: 0.8em, below: 0.8em)
  show footnote.entry: set text(size: 10pt)
  show footnote.entry: set par(leading: 0em, spacing: 0em)
  set figure(numbering: "1")
  show figure.where(kind: image): set figure(supplement: [Abbildung])
  show figure.where(kind: table): set figure(supplement: [Tabelle])
  show figure: set block(above: 1em, below: 1em)
  show figure.caption: set text(size: 10pt)
  show figure.caption: set par(justify: false, leading: 0.2em)
  body
}
