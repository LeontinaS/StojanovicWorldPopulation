CountryPopulation <- function(country){
  if(!country %in% WorldPopulation$Country){
    stop("Country not found in the dataset. Please check the country name.")
  }

population_data <- dplyr::filter(WorldPopulation, Country == country)

ggplot2::ggplot(population_data, ggplot2::aes(x = Year, y = Population)) +
  ggplot2::geom_line() +
  ggplot2::labs(title = paste("Population of", country),
                x = "Year",
                y = "Population")}
