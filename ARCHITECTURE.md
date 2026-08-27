# Repository architecture and maintenance

This document describes how the CV repository is maintained. The public-facing
`README.md` is intentionally limited to a short description and links to the
published documents.

All files in this repository are public. Do not add private filesystem paths,
credentials, unpublished material, or internal-only operational details.

## Source layout

The three root-level LaTeX files are stable document entry points:

- `cv-long.tex`
- `cv-one-page.tex`
- `bibliography.tex`

Shared content and formatting live under `tex/`, so publication, profile, and
contact updates only need to be made once.

## Building and validation

Run `make` to build all PDFs and `make check-pages` to enforce the layout
contract. The one-page summary must remain exactly one page and the long CV must
remain exactly five pages.

GitHub Actions performs the same build and page checks, then publishes the PDFs
to the `pdf` branch used by GitHub Pages. Action dependencies are pinned to
immutable release commits.

## Publication maintenance contract

The CV publication count includes all peer-reviewed published outputs, including
conference proceedings such as HaloAE, and excludes preprints. Authorship-role
counts use the same published-output denominator.

Selected-publication authorship marks are mandatory and derived from the archive
role flags. Superscript `*` means first/co-first author and superscript `#` means
last/co-last/corresponding author. Show the mark both beside the publication year
and beside Matthieu Foll's underlined name; show both marks when both roles apply.

Routine metric refreshes preserve the existing CV text, publication selection,
ordering, and authorship marks unless an editorial change is explicitly requested.
Update only verified metric values and their associated presentation, including
the small `>20/year` and `>50/year` citation-performance logos. Compile every
entry point and pass the page-limit checks before committing or publishing.
