#' Print a random Unix fortune
#'
#' Prints a random fortune --- an aphorism, quip, or quote --- drawn from the
#' historical Unix and BSD `fortune` collections bundled with this package. A
#' fortune is chosen uniformly at random from the de-duplicated corpus.
#'
#' The bundled corpus is a curated subset of the original files: the
#' ROT13-encoded "offensive" sets, the bawdy limerick set, and individual
#' entries that are offensive by contemporary standards have been removed. The
#' remaining material is historical and may still contain dated content.
#'
#' Use [set.seed()] beforehand if you need a reproducible result.
#'
#' @return The chosen fortune, returned invisibly as a single character string
#'   (the same text that is printed).
#' @examples
#' fortune()
#' @export
fortune <- function() {
  chosen <- fortunes[sample.int(length(fortunes), 1L)]
  cat(chosen, "\n", sep = "")
  invisible(chosen)
}
