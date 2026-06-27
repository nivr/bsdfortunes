# bsdfortunes 0.1.0

Initial release.

- `fortune()` prints a random fortune drawn uniformly from the bundled classic
  Unix and BSD fortune collections (V7, V8, 32V, 2.9BSD–4.4BSD, Net2), plus the
  Zippy and Star Trek sets.
- The bundled data is a curated subset of the originals: the ROT13-encoded
  "offensive" (`-o`) sets and the limerick set are omitted entirely, along with
  individual entries that are offensive by contemporary standards. See
  `inst/COPYRIGHTS` for provenance and licensing.
- Fortune text is returned invisibly for use in pipelines and tests.
- Fortune data is stored as a single de-duplicated, UTF-8 corpus inside the
  package and sampled uniformly. The historical BSD releases are cumulative, so
  the original files contained many exact duplicates (about half of all
  entries); collapsing them makes each distinct fortune equally likely.
