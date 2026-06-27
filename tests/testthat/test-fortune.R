# fortune() output -----------------------------------------------------------

test_that("fortune() returns a non-empty character string", {
  result <- fortune()
  expect_type(result, "character")
  expect_length(result, 1)
  expect_true(nzchar(trimws(result)))
})

test_that("fortune() prints what it returns", {
  out <- capture.output(result <- fortune())
  expect_true(length(out) >= 1)
  expect_true(any(nzchar(out)))
  # The printed text is the returned fortune.
  expect_equal(paste(out, collapse = "\n"), result)
})

test_that("fortune() runs many times without error", {
  for (i in seq_len(100)) {
    f <- fortune()
    expect_true(nzchar(trimws(f)))
  }
})


# Reproducibility ------------------------------------------------------------

test_that("set.seed() makes fortune() reproducible", {
  set.seed(42)
  a <- fortune()
  set.seed(42)
  b <- fortune()
  expect_identical(a, b)
})


# Corpus integrity -----------------------------------------------------------

test_that("the bundled corpus is non-empty, de-duplicated, and valid UTF-8", {
  corpus <- bsdfortunes:::fortunes
  expect_gt(length(corpus), 10000)
  expect_true(all(nzchar(trimws(corpus))))
  expect_equal(anyDuplicated(corpus), 0L)
  expect_true(all(validUTF8(corpus)))
})
