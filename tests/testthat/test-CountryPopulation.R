test_that("CountryPopulation checks country names", {
  CountryPopulation("Brazil")
  expect_error(CountryPopulation("Atlantis"))
})
