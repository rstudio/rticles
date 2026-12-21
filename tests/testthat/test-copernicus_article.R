test_that("the Copernicus template defaults to English", {
  skip_if_not_pandoc("2.8")
  tex <- template_pandoc(
    list(journal = "gc"),
    find_resource("copernicus"),
    withr::local_tempfile(fileext = ".tex")
  )
  expect_identical(
    grep("^\\\\documentclass", xfun::read_utf8(tex), value = TRUE),
    "\\documentclass[gc, manuscript, english]{copernicus}"
  )
})
