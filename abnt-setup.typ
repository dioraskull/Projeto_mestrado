// Configuração tipográfica ABNT (NBR 14724 / NBR 6024) aplicada após o template base do Quarto
#set page(
  paper: "a4",
  margin: (top: 3cm, left: 3cm, bottom: 2cm, right: 2cm),
  numbering: none,
  footer: none,
  header: context {
    let inicio = query(<inicio-texto>)
    if inicio.len() > 0 and here().page() >= inicio.first().location().page() {
      let pg = counter(page).get().first()
      align(right, text(font: ("Times New Roman", "Liberation Serif"), size: 10pt)[#pg])
    }
  },
  header-ascent: 30%,
)

// Sumário conforme ABNT NBR 6027: página própria, sem recuo de parágrafo, hierarquia compatível com as seções
#show outline: it => {
  set par(first-line-indent: 0cm, justify: false, leading: 0.75em, spacing: 0.5em)
  set text(font: ("Times New Roman", "Liberation Serif", "New Computer Modern"), size: 12pt)
  it
  pagebreak(weak: true)
}

#show outline.entry.where(level: 1): it => {
  v(0.4em, weak: true)
  strong(upper(it))
}

#show outline.entry.where(level: 2): it => {
  upper(it)
}

#show outline.entry.where(level: 3): it => {
  strong(it)
}

#show outline.entry.where(level: 4): it => {
  emph(it)
}

#set text(
  font: ("Times New Roman", "Liberation Serif", "New Computer Modern"),
  size: 12pt,
  lang: "pt",
  region: "BR",
  hyphenate: false,
)

// Corpo do texto: espaçamento 1,5, justificado e recuo de 1,25 cm na 1ª linha de todos os parágrafos
#set par(
  leading: 0.95em,
  spacing: 0.95em,
  justify: true,
  first-line-indent: (amount: 1.25cm, all: true),
)

// Listas com recuo limpo e sem deslocamento de primeira linha
#set list(indent: 1.25cm, body-indent: 0.5em)
#set enum(indent: 1.25cm, body-indent: 0.5em)

// Hierarquia de seções conforme ABNT NBR 6024 e NBR 14724 (todas em fonte 12pt)
#show heading: it => {
  set par(first-line-indent: 0cm, justify: false, leading: 0.95em)
  set text(font: ("Times New Roman", "Liberation Serif", "New Computer Modern"), size: 12pt)

  if it.level == 1 and it.numbering == none {
    // Títulos sem indicativo numérico (ex.: SUMÁRIO, REFERÊNCIAS): centralizados, CAIXA ALTA e negrito
    if counter(page).get().first() > 1 {
      pagebreak(weak: true)
    }
    block(sticky: true, width: 100%, above: 0pt, below: 1.5em)[
      #align(center)[
        #text(weight: "bold")[#upper(it.body)]
      ]
    ]
  } else if it.level == 1 {
    // Seção primária (1): nova página, alinhada à esquerda, CAIXA ALTA e negrito
    let num = counter(heading).display(it.numbering)
    if num != "1" {
      pagebreak(weak: true)
    }
    block(sticky: true, above: 1.5em, below: 1.5em)[
      #text(weight: "bold")[#upper[#num #it.body]]
    ]
  } else if it.level == 2 {
    // Seção secundária (1.1): CAIXA ALTA sem negrito
    let num = counter(heading).display(it.numbering)
    block(sticky: true, above: 1.5em, below: 1.5em)[
      #text(weight: "regular")[#upper[#num #it.body]]
    ]
  } else if it.level == 3 {
    // Seção terciária (1.1.1): negrito, apenas inicial maiúscula
    let num = counter(heading).display(it.numbering)
    block(sticky: true, above: 1.5em, below: 1.5em)[
      #text(weight: "bold")[#num #it.body]
    ]
  } else {
    // Seção quaternária (1.1.1.1): sem negrito (itálico), apenas inicial maiúscula
    let num = counter(heading).display(it.numbering)
    block(sticky: true, above: 1.5em, below: 1.5em)[
      #text(weight: "regular", style: "italic")[#num #it.body]
    ]
  }
}

// Figuras, quadros e tabelas conforme ABNT NBR 14724 (título 10pt centralizado acima)
#show figure: set block(above: 1.4em, below: 1.0em, breakable: false)
#show figure.where(kind: table): set figure.caption(position: top)
#show figure.where(kind: image): set figure.caption(position: top)
#show figure.caption: it => {
  set text(font: ("Times New Roman", "Liberation Serif"), size: 10pt)
  set par(first-line-indent: 0cm, justify: false, leading: 0.55em)
  align(center, block(below: 0.5em, it))
}

// Tabelas e quadros: fonte 10pt, espaçamento simples, sem recuo de primeira linha
#show table: it => {
  set text(font: ("Times New Roman", "Liberation Serif"), size: 10pt)
  set par(first-line-indent: 0cm, justify: false, leading: 0.55em, spacing: 0.4em)
  it
}

// Citações diretas longas (>3 linhas): recuo de 4 cm, fonte 10pt, espaçamento simples
#show quote.where(block: true): it => {
  set text(font: ("Times New Roman", "Liberation Serif"), size: 10pt)
  set par(first-line-indent: 0cm, justify: true, leading: 0.55em)
  pad(left: 4cm, top: 0.8em, bottom: 0.8em, it.body)
}
