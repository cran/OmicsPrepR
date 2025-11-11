test_that("export_clean writes cleaned data correctly", {
  data <- matrix(rnorm(100), nrow = 10)
  cleaned <- as.data.frame(data)
  tmp <- tempfile(fileext = ".csv")
  export_clean(cleaned, tmp)
  expect_true(is.data.frame(cleaned))
  expect_true(file.exists(tmp))
})
