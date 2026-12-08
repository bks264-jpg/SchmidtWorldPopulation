library(tidyverse)
library(readxl)

WorldPop_raw <- read_excel("data-raw/World_Population.xlsx", sheet = "ESTIMATES", skip = 16)

WorldPopulation <- WorldPop_raw %>%
  filter(Type == "Country/Area") %>%
  select(Country = `Region, subregion, country or area *`, matches("^\\d{4}$")) %>%
  pivot_longer(
    cols = matches("^\\d{4}$"),
    names_to = "Year",
    values_to = "Population"
  ) %>%
  mutate(
    Year = as.numeric(Year),
    Population = as.numeric(Population)
  )

usethis::use_data(WorldPopulation, overwrite = TRUE)
