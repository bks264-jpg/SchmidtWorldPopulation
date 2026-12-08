#' FIFA World Cup Attendance and Goal Statistics
#'
#' Historical tournament statistics for all 23 FIFA World Cups, including
#' matches played, total goals scored, and total and average attendance.
#'
#' @format A tibble with 23 rows and 5 variables:
#' \describe{
#'   \item{WorldCup}{Unique tournament identifier combining year and host country (character)}
#'   \item{Matches}{Number of matches played in the tournament (numeric)}
#'   \item{Goals}{Total goals scored in the tournament (numeric)}
#'   \item{Totalattendance}{Total tournament attendance (numeric)}
#'   \item{Averageattendance}{Average attendance per match (numeric)}
#' }
#' @source \url{https://en.wikipedia.org/wiki/FIFA_World_Cup_records_and_statistics}
"World_Cup"
