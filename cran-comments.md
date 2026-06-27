# cran-comments

## Test environments

* Local: Windows 11, R 4.6.0 -- `R CMD check --as-cran` returns
  0 errors | 0 warnings | 0 notes (HTML vignette and PDF reference manual
  build locally via pandoc and a TinyTeX installation).
* win-builder: R-devel and R-release. still to do.
* R-hub. to do

## R CMD check results

Expected on a clean CRAN run: 0 errors | 0 warnings | 1 note.

* This is a new submission.

## Submission notes

* This package bundles a curated, de-duplicated subset of the historical Unix
  and BSD `fortune` collections. The material dates from the 1970s to the 1990s
  and may contain dated content; the traditional "offensive" (`-o`) collections,
  the limerick set, and individual entries that are offensive by contemporary
  standards have been removed entirely. A disclaimer appears in the package
  Description, the manual page, and the README.

* Data licensing is documented in `inst/COPYRIGHTS`: the V7, V8, and 32V files
  are covered by the Caldera International ancient-Unix grant (2002); the BSD
  files are covered by the BSD licenses or are in the public domain. The R code
  is released under the MIT license.

* The fortune text is stored as a single xz-compressed internal dataset
  (`R/sysdata.rda`) to keep the installed package size small.
