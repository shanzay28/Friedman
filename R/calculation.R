#' Add Two Numbers
#'
#' @param x A numeric value
#' @param y A numeric value
#' @return The sum of x and y
#' @examples
#' add_numbers(3, 5)
#' @export
add_numbers <- function(x, y) {
  if (!is.numeric(x) || !is.numeric(y)) stop("Both inputs must be numeric")
  x + y
}

#' Calculate Mean with NA Handling
#'
#' @param x A numeric vector
#' @param na.rm Logical; remove missing values? Default TRUE.
#' @return The mean of x
#' @examples
#' calculate_mean(c(1, NA, 3))
#' @export
calculate_mean <- function(x, na.rm = TRUE) {
  if (!is.numeric(x)) stop("Input must be numeric")
  mean(x, na.rm = na.rm)
}

#' Convert Fahrenheit to Kelvin
#'
#' @param temp_F Numeric temperature in Fahrenheit
#' @return Temperature in Kelvin
#' @examples
#' fahrenheit_to_kelvin(32)
#' @export
fahrenheit_to_kelvin <- function(temp_F) {
  (temp_F - 32) * 5/9 + 273.15
}
