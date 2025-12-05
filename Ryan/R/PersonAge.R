
#' Finding out the person's age
#'
#'@param age is a numeric value depicting age
#'@return stating the persons age
#'@examples
#'Persons_age(45)
#'Persons_age()
#'@export
Persons_age <- function(age = 35){
paste("I am", age)
}

#' S3 Class example
#'
#' @param age The age numeric value
#' @return A class object 'age_result'
#' @export
age_result <- function(age) structure(list(age = age), class = "age_result")

#' age_result being printed in class
#'
#' @param x class object 'age_result'
#' @export
#' @examples
#' result <-age_result(35)
#' print(result)
print.age_result <- function (x, ...) {
  cat("Calculated Age:", x$age, "years\n")
}


#' Calculating the ages through the mean
#' @param ages A vector of the ages
#' @return The mean value of all the ages combined
#' @examples
#' Mean(c(27, 28, 38, 52, 65, 44))
#' @export
Mean_age <- function(ages){
  if (!is.numeric(ages)) {
    stop("Input must be numeric")
  }

  mean(ages, na.rm = TRUE)

}

#' Creating a histogram for a visual of ages
#'
#' @param age data frame including column numeric 'age'
#' @return The plot of all the ages
#' @examples
#' Plotting_ages(df)
#' @export
Plotting_ages <- function(df) {
ggplot2::ggplot(df, ggplot2:: aes(x = age)) +
  ggplot2::geom_histogram()
}

#@param Whats permitted in the function
#@return Providing the value
#@export letting people access
#@examples giving explanation through description
# Imports: ggplot2
