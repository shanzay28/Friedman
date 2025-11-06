#' Print a greeting
#'
#' A tiny example function that prints "Hello, world!".
#'
#' @return Invisibly returns TRUE after printing.
#' @examples
#' hello()
#' @export
hello <- function() {
  print("Hello, world!")
  invisible(TRUE)
}
