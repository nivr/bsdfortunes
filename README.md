# bsdfortunes

Print a random fortune — an aphorism, quip, or quote — straight from the classic UNIX `fortune` files, in R.

This bundles a curated subset of the historical fortune collections (V7, V8, and 32V Unix; 2.9BSD through 4.4BSD; and Net2), plus the Zippy and Star Trek sets, de-duplicated into a single corpus so every distinct fortune is equally likely.

## Install

```r
# install.packages("remotes")
remotes::install_github("nivr/bsdfortunes")
```

## Use

```r
library(bsdfortunes)
fortune()
```

## Content

The fortune files are historical material dating from the 1970s–1990s. The bundled data is a **curated subset**: the ROT13-encoded "offensive" (`-o`) sets and the bawdy limerick set have been removed entirely, along with individual entries that are offensive by contemporary standards (slurs, and jokes trivializing sexual violence). The remaining material is otherwise unedited and may still contain dated humor reflective of its era. See [`inst/COPYRIGHTS`](inst/COPYRIGHTS) for data provenance and licensing.

## Why

I miss the UNIX fortune program and wanted to see the original collection when loading R.

## Note

Not the CRAN [`fortunes`](https://cran.r-project.org/package=fortunes) package (which serves R-community quotes) — this is the actual Unix `fortune`, classic collections.
