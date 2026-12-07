#' Create a Population Graph for a Specific Country
#'
#' This function generates a line graph showing the population of a specified
#' country from 1950 to 2020 using the WorldPopulation dataset.
#'
#' @param country A character string specifying the name of the country.
#'
#' @return A ggplot object representing the population graph for the specified
#' country.
#'
#' @export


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
