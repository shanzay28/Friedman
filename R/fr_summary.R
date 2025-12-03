#' Summarize a numeric vector with basic statistics
#'
#' @description
#' `fr_summary()` takes a numeric vector and returns a summary object of
#' class `"friedman_result"` containing basic descriptive statistics.
#'
#' @param x A numeric vector.
#'
#' @return An object of class `"friedman_result"` containing:
#'   - `n`: number of non-missing values
#'   - `mean`: mean of `x`
#'   - `sd`: standard deviation of `x`
#'   - `min`: minimum value
#'   - `max`: maximum value
#'
#' @examples
#' fr_summary(c(1, 2, 3, 4, 5))
#'
#' @export
fr_summary <- function(x) {
  # Defensive programming: input checks
  if (missing(x)) {
    stop("Argument `x` is missing. Please supply a numeric vector.", call. = FALSE)
  }

  if (!is.numeric(x)) {
    stop("`x` must be numeric.", call. = FALSE)
  }

  if (length(x) == 0L) {
    stop("`x` must have length > 0.", call. = FALSE)
  }

  x <- stats::na.omit(x)

  stats_list <- list(
    n    = length(x),
    mean = mean(x),
    sd   = stats::sd(x),
    min  = min(x),
    max  = max(x)
  )

  structure(
    list(
      input = x,
      stats = stats_list
    ),
    class = "friedman_result"
  )
}
