#' Clean a numeric vector by removing missing and extreme values
#'
#' @description
#' `fr_clean_numeric()` removes `NA`s and optionally filters out extreme
#' values based on a z-score threshold.
#'
#' @param x A numeric vector.
#' @param z_thresh A positive number specifying the maximum absolute z-score
#'   allowed. Values with |z| > z_thresh are removed.
#'
#' @return A cleaned numeric vector.
#'
#' @examples
#' x <- c(1, 2, 3, 100, NA)
#' fr_clean_numeric(x, z_thresh = 2)
#'
#' @export
fr_clean_numeric <- function(x, z_thresh = 3) {
  # Defensive programming
  if (!is.numeric(x)) {
    stop("`x` must be numeric.", call. = FALSE)
  }
  if (!is.numeric(z_thresh) || length(z_thresh) != 1L || z_thresh <= 0) {
    stop("`z_thresh` must be a single positive numeric value.", call. = FALSE)
  }

  x <- stats::na.omit(x)
  if (length(x) == 0L) {
    warning("All values are missing after removing NA; returning numeric(0).", call. = FALSE)
    return(x)
  }

  z <- (x - mean(x)) / stats::sd(x)
  keep <- abs(z) <= z_thresh
  x[keep]
}
