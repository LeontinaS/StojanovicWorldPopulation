library(readxl)
library(tidyverse)

World_Population <- read_excel("data-raw/World_Population.xlsx",
                               sheet = "ESTIMATES", skip = 16)



WorldPopulation <- World_Population %>%
  filter(Type == "Country/Area") %>%
  rename(Country = "Region, subregion, country or area *") %>%
  select(Country, matches("^19[5-9][0-9]|20[0-1][0-9]|2020$")) %>%
  pivot_longer(
    cols = -Country,
    names_to = "Year",
    values_to = "Population") %>%
  mutate(Year = as.numeric(Year),
         Population = as.numeric(Population))



usethis::use_data(WorldPopulation, overwrite = TRUE)
