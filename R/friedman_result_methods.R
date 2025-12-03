#' Print method for friedman_result objects
#'
#' @param x An object of class `friedman_result`.
#' @param ... Additional arguments (ignored).
#'
#' @export
print.friedman_result <- function(x, ...) {
  cat("Friedman summary result\n")
  cat("------------------------\n")
  cat("n   :", x$stats$n, "\n")
  cat("mean:", x$stats$mean, "\n")
  cat("sd  :", x$stats$sd, "\n")
  cat("min :", x$stats$min, "\n")
  cat("max :", x$stats$max, "\n")
  invisible(x)
}

#' Summary method for friedman_result objects
#'
#' @param object An object of class `friedman_result`.
#' @param ... Additional arguments (ignored).
#'
#' @export
summary.friedman_result <- function(object, ...) {
  object$stats
}

#' Plot method for friedman_result objects
#'
#' @param x An object of class `friedman_result`.
#' @param ... Additional arguments passed to graphics::hist().
#'
#' @export
plot.friedman_result <- function(x, ...) {
  graphics::hist(
    x$input,
    main = "Histogram of input values",
    xlab = "Values",
    ...
  )
}
