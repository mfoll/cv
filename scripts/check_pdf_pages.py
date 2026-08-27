"""Enforce the public CV page-count contract."""

from pathlib import Path

from pypdf import PdfReader


EXPECTED_PAGES = {
    Path("cv-one-page.pdf"): 1,
    Path("cv-long.pdf"): 5,
}


def main() -> None:
    failures = []
    for path, expected in EXPECTED_PAGES.items():
        actual = len(PdfReader(path).pages)
        print(f"{path}: {actual} page(s), expected {expected}")
        if actual != expected:
            failures.append(f"{path}: expected {expected}, found {actual}")

    if failures:
        raise SystemExit("Page-count check failed:\n" + "\n".join(failures))


if __name__ == "__main__":
    main()
