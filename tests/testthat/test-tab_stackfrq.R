test_that("tab_stackfrq keeps variable labels that contain CSS class names", {
  set.seed(1)
  d <- data.frame(
    a = sample(1:4, 50, TRUE),
    b = sample(1:4, 50, TRUE)
  )
  tab <- tab_stackfrq(d, var.labels = c("research", "search arc"), alternate.rows = TRUE)
  expect_match(tab$knitr, ">research</td>", fixed = TRUE)
  expect_match(tab$knitr, ">search arc</td>", fixed = TRUE)
  expect_match(tab$knitr, "background-color:#eaeaea;", fixed = TRUE)
})
