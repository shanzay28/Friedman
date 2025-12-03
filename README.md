Friedman R Package — Final Project (LIS4370)
================

# Friedman R Package — Final Project

The **Friedman** package is a small, beginner-friendly R package I
created for my final project in LIS4370. The purpose of the package is
to show that I understand how to build an R package from the ground up —
including functions, documentation, S3 methods, and proper metadata.

The package focuses on simple numeric data tasks such as cleaning values
and generating quick descriptive statistics. It is meant to be easy to
read, easy to use, and a clear example of how R packages are structured.

------------------------------------------------------------------------

# Introduction of the Package

The Friedman package provides a few basic tools that help work with
numeric vectors. It can:

- remove missing values and extreme outliers  
- calculate simple summary statistics  
- return results as a custom S3 object  
- display those results using custom print, summary, and plot methods

The main goal is not to be a large or complex package, but to
demonstrate clean coding practices and show how different parts of an R
package work together.

------------------------------------------------------------------------

# How Many Unique Functions Does the Package Provide?

The package includes **four main functions**:

1.  `hello()` — a simple example function from the package template  
2.  `calculation()` — an earlier numeric example  
3.  `fr_clean_numeric()` — cleans numeric data (removes NA and
    outliers)  
4.  `fr_summary()` — creates descriptive statistics and returns them as
    an S3 object

There are also **three S3 methods** that extend this functionality:

- `print.friedman_result()`  
- `summary.friedman_result()`  
- `plot.friedman_result()`

Together, these show how to design both regular functions and custom
object behavior in R.

------------------------------------------------------------------------

# External Libraries / Dependencies

The package keeps dependencies minimal. It uses only two built-in
libraries:

- **stats** — for summary statistics and handling missing values  
- **graphics** — for creating a histogram in the plot method

These keep the package lightweight and easy to install.

------------------------------------------------------------------------

# DESCRIPTION Metadata Included

The `DESCRIPTION` file is one of the most important parts of the
package. Mine includes:

- **Package name:** Friedman  
- **Title:** Simple Tools for Descriptive Statistics and Numeric Data
  Cleaning  
- **Version:** 0.0.0.9000  
- **Author:** Shanzay Khan (as both author and creator)  
- **Description:** A short paragraph about what the package does  
- **Depends:** R (\>= 4.3.0)  
- **Imports:** stats, graphics  
- **License:** MIT + file LICENSE  
- **URL:** GitHub repository link  
- **BugReports:** Issues page link  
- **Suggests:** testthat  
- **Encoding:** UTF-8

These fields tell R how to install, document, and understand the
package.

------------------------------------------------------------------------

# License Used

The package is released under the **MIT License**, which is a simple and
permissive open-source license. It allows others to reuse and modify the
code freely as long as they include the license notice. This is common
for educational and personal projects.

------------------------------------------------------------------------

# Object System Used: S3

This package uses the **S3 object system**, which is the simplest and
most common system in R.

### The S3 class included:

- `"friedman_result"` — created when you run `fr_summary()`

### The S3 methods implemented are:

- `print.friedman_result()` — shows a clean summary  
- `summary.friedman_result()` — returns the stats as a list  
- `plot.friedman_result()` — draws a histogram of the numeric values

These methods help turn plain numeric statistics into a more structured
and interactive object.

------------------------------------------------------------------------

# Example of How to Use the Package

\`\`\`r library(Friedman)

x \<- c(1, 2, 3, 4, 5, 100, NA)

# Clean the numeric vector

x_clean \<- fr_clean_numeric(x, z_thresh = 2)

# Get summary statistics

res \<- fr_summary(x_clean)

# S3 methods in action

res \# custom print method summary(res) \# summary method plot(res) \#
plot method
