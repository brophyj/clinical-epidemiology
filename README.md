# (Mostly) Clinical Epidemiology with R

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25545586.svg)](https://doi.org/10.5281/zenodo.25545586)

A Quarto book of ten chapters on the methods of clinical epidemiology, with all the R code shown and explained. It is the revised 2026 version of a bookdown book from 2021.

**Read online:** <https://brophyj.com/clinical-epidemiology/>

**Cite:** see [`CITATION.cff`](CITATION.cff), or "How to cite this book" in the preface.

**Licence:** text CC BY-NC-ND 4.0, code MIT, other material as listed in [`LICENSE.md`](LICENSE.md).

## Building the book

    quarto render            # whole book -> _book/index.html

Before each render, `purl_chapters.R` writes the code of each chapter to `code/<chapter>.R`, and makes `code/clinical_epi_files.zip` with all the scripts, data and images. `freeze: auto` means that the chunks of a chapter are run again only when the chapter changes.

## Updating the website

See [`UPDATING.md`](UPDATING.md).
