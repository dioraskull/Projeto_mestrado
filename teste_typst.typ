#set document(title: "Relatório Teste — Typst", author: "Lucas")
#set page(
  paper: "a4",
  margin: (x: 2.5cm, y: 2.5cm),
  numbering: "1",
)
#set text(font: "New Computer Modern", lang: "pt", size: 11pt)
#set heading(numbering: "1.1")

#align(center)[
  #text(18pt, weight: "bold")[Relatório Técnico de Teste]
  #v(4pt)
  #text(11pt, fill: luma(90))[Integração Local com Typst 0.15 + Antigravity]
  #v(12pt)
  #line(length: 100%, stroke: 0.5pt + luma(180))
]

#v(12pt)

= Introdução

Este documento foi criado e compilado localmente com *Typst*, sem depender de servidores externos ou planos pagos. Ele demonstra tipografia acadêmica, tabelas e equações matemáticas prontas para relatórios, artigos e trabalhos técnicos.

= Camadas do Projeto QGIS

A tabela abaixo resume as camadas vetoriais presentes no projeto atual do QGIS:

#figure(
  table(
    columns: (auto, auto, auto),
    inset: 8pt,
    align: (left, center, right),
    fill: (_, row) => if row == 0 { luma(235) } else { none },
    [*Camada*], [*Geometria*], [*Feições*],
    [Malha Viária], [Linha], [5.318],
    [Prédios (Zona Leste)], [Polígono], [7.586],
    [Rio Poti], [Polígono], [13],
    [Rio Poti (Eixo)], [Linha], [4],
  ),
  caption: [Resumo das camadas vetoriais do projeto.],
)

= Exemplo de Equação

A densidade de edificações $D$ em uma área $A$ pode ser expressa por:

$ D = frac(N_"prédios", A) = frac(7586, A) $

onde $N_"prédios"$ representa o número total de polígonos de edificações na área de estudo.
