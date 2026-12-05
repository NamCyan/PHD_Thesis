# HUST doctoral dissertation template (English)

Formatted after the HUST *Guidelines for presenting the dissertation, the dissertation summary and the collection of published works* and the three cover appendices. Template only, no content.

## Build

Needs **XeLaTeX + Biber** (MiKTeX or TeX Live). Fonts: Times New Roman + Arial (falls back to TeX Gyre Termes/Heros if missing).

```
latexmk -xelatex main.tex          # dissertation       -> main.pdf
latexmk -xelatex summary.tex       # summary (A5)       -> summary.pdf
latexmk -xelatex collection.tex    # collection (A4)    -> collection.pdf
```

`latexmk` needs Perl. Without it run by hand: `xelatex main`, `biber main`, `xelatex main` (twice).
Keep the folder path short (Windows ~260 character limit).

## Files

| File | Purpose |
|---|---|
| `info.tex` | **Edit first**: candidate, title, major, code, supervisors, year. Shared by all three books |
| `main.tex` | Dissertation: covers, declaration, acknowledgements, contents, symbols, tables, figures, chapters, conclusions, publications, references, appendices |
| `chapters/` | `introduction`, `chapter1..3`, `conclusion`, `appendix` (add/remove chapters in `main.tex`). `chapter1.tex` has formatting demos; delete them |
| `frontmatter/` | covers, declaration, acknowledgements, symbols and abbreviations |
| `publications-list.tex` | The candidate's published works. Shared by dissertation, summary, collection |
| `references.bib` | References (biblatex). Two sample entries |
| `summary.tex`, `collection.tex` | Summary book, collection book (cover, list, scoring page) |
| `hustthesis.cls` | All formatting |

## Rules built in

- A4; margins top/bottom/right 2.5 cm, left 3 cm; one-sided; body Times New Roman 13, line pitch 18 pt (`\hust@bl` in the class), indent 1 cm.
- Chapter: Arial 16 bold, upper case, `1.` (no word "Chapter", no Roman numerals; option `[chapter]` gives `Chapter 1.`). Section `1.1`: Arial 14 bold. Sub-section `1.1.1`: Arial 13 bold. `1.1.1.1`: Arial 13 regular italic. Never 5 number groups (`secnumdepth=3`); use bullets or a), b), c) below that.
- Figures, tables, equations numbered per chapter (Figure 1.2, Table 3.5, (2.15)); caption Times New Roman 12 italic; **table caption above, figure caption below**; credit sources in the caption: `\caption{... (source: \cite{key})}`. Equation numbers flush right.
- Page numbers: number only, bottom centre; roman for front matter, arabic from the Introduction. Cover pages unnumbered.
- References: numbered by first citation `[1]`, `Authors (year), "Title", Publisher.`; only the title is italic. Keep names in original form; use `{{Name Order}}` in the `.bib` to prevent reordering.
- Your own works in the list of publications are **not** put in `references.bib`.
- Appendix: `\appendix` then `\chapter{...}`; headings read "Appendix A.", figures/tables A.1.
- Cover, inner title, summary covers, collection cover/list: double border.
- Summary: A5 140x210 mm, TNR 11, 2 cm margins, max 24 printed pages double-sided; cover unnumbered; copy the full Conclusions; publications on the back cover. Leave the three reviewers blank until the University-level defence decision.
- Collection: after the scoring page, insert for each work (in chronological order) its journal/proceedings cover, contents page and full paper with `\includepdf`. Set `\printnotesfalse` for the official print.

## Notes

- The guideline does not fix line spacing; 13/18 pt is about 1.2 lines in Word. Ask your unit if 1.5 is needed.
- The appendix 2 header says 140 x 200 mm while the guideline text says 140 x 210 mm; the template uses 140 x 210.
