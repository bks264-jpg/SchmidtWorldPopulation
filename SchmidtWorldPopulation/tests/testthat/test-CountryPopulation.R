test_that("CountryPopulation throws an error when country is not in WorldPopulation", {
  expect_error(CountryPopulation("NotACountry"))
  expect_error(CountryPopulation("Atlantis"))
})

test_that("CountryPopulation returns a ggplot for valid countries", {
  p <- CountryPopulation("Italy")
  expect_s3_class(p, "ggplot")
})
