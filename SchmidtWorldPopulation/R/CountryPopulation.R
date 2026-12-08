#' Plot Population Growth for a UN Country (1950-2020)
#'
#' Generates a black-and-white line plot of annual population estimates from
#' 1950 to 2020 for a specified country in the \code{WorldPopulation} dataset.
#'
#' @param country_name A character string specifying the exact country name
#'   as listed in \code{WorldPopulation$Country} (e.g., \code{"Italy"}).
#'
#' @return A \code{ggplot} object showing population over time.
#' @export
#' @importFrom dplyr filter
#' @importFrom ggplot2 ggplot aes geom_line labs theme_bw
#' @importFrom magrittr %>%
#' @importFrom rlang .data
#'
#' @examples
#' CountryPopulation("Italy")
CountryPopulation <- function(country_name) {
  if (!(country_name %in% SchmidtWorldPopulation::WorldPopulation$Country)) {
    stop("Country not found in WorldPopulation dataset.")
  }

  SchmidtWorldPopulation::WorldPopulation %>%
    dplyr::filter(.data$Country == country_name) %>%
    ggplot2::ggplot(ggplot2::aes(x = .data$Year, y = .data$Population)) +
    ggplot2::geom_line() +
    ggplot2::labs(
      title = country_name,
      x = "Year",
      y = "Population (in thousands)"
    ) +
    ggplot2::theme_bw()
}
