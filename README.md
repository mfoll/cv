# Matthieu Foll Curriculum Vitae

This repository contains my academic CV, built automaticaly from LaTeX sources using GitHub Actions and rendered on GitHub Pages

**View** my latest compiled long CV PDF:
[cv-long.pdf](https://mfoll.github.io/cv/cv-long.pdf)

**View** my latest compiled one-page CV PDF:
[cv-one-page.pdf](https://mfoll.github.io/cv/cv-one-page.pdf)

## Source layout

The three root-level LaTeX files are stable document entry points. Shared content
and formatting live under `tex/`, so publication, profile, and contact updates
only need to be made once. Run `make` to build all PDFs and `make check-pages`
to enforce the one-page summary and five-page long-CV limits.

The CV publication count includes all peer-reviewed published outputs, including
conference proceedings such as HaloAE, and excludes preprints. Authorship-role
counts use the same published-output denominator.

Selected-publication authorship marks are mandatory and derived from the archive
role flags: superscript `*` means first/co-first author and superscript `#` means
last/co-last/corresponding author. Show the mark both beside the publication year
and beside Matthieu Foll's underlined name; show both marks when both roles apply.

## Metric-only maintenance contract

Routine metric refreshes preserve the existing CV text, publication selection,
ordering, and authorship marks unless an editorial change is explicitly requested.
Update only verified metric values and their associated presentation, including
the small `>20/year` and `>50/year` citation-performance logos. Compile every
entry point after a change and require exactly one page for `cv-one-page.pdf` and
five pages for `cv-long.pdf` before committing or publishing.

## Template

This CV uses ["this template"](https://github.com/leouieda/cv/generate). 

You're free to reuse and modify the LaTeX template source code under the terms of the [BSD 3-clause License](https://opensource.org/licenses/BSD-3-Clause) (see `LICENSE.txt`).
