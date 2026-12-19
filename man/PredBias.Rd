% Generated manually. Edit R/PredBias.R and run devtools::document() to update.
\name{PredBias}
\alias{PredBias}
\title{Predictive Bias Analysis}
\usage{
PredBias(
  Combined,
  x,
  y,
  output_file_name,
  scatterplot_file_name,
  predictor_histogram_file_name,
  criterion_histogram_file_name,
  display_plots = FALSE
)
}
\arguments{
\item{Combined}{A data frame containing predictor, criterion, and group
columns. The group column must be named \code{ref_foc} with values
\code{"a_reference"} and \code{"b_focal"}.}

\item{x}{Character string naming the predictor column in \code{Combined}.}

\item{y}{Character string naming the criterion column in \code{Combined}.}

\item{output_file_name}{Path for the CSV file of analysis results.}

\item{scatterplot_file_name}{Path for the scatterplot PNG file.}

\item{predictor_histogram_file_name}{Path for the predictor histogram PNG.}

\item{criterion_histogram_file_name}{Path for the criterion histogram PNG.}

\item{display_plots}{Logical; if \code{TRUE}, also print plots to the active
graphics device after writing PNGs. Default is \code{FALSE}.}
}
\value{
A named list of tibbles for downstream workflows, with elements:
\describe{
  \item{gulliksen_wilks}{Gulliksen-Wilks chi-square tests (GWA/GWB/GWC).}
  \item{cleary}{Cleary moderated multiple regression step results.}
  \item{differential_validity}{Group validities and Fisher z comparison
    (educational measurement approach).}
  \item{separate_regressions}{Separate reference and focal regressions.}
  \item{descriptives}{Group descriptive statistics and mean-difference t-tests.}
  \item{effect_sizes}{Cohen's d and Hedges' g for predictor and criterion.}
  \item{residuals}{Residual mean/SD summaries by group.}
  \item{assumption_checks}{Levene and Breusch-Pagan diagnostics.}
  \item{all_results}{One-row tibble of all metrics (same content written to CSV).}
  \item{plots}{Named list of ggplot objects (\code{scatterplot},
    \code{predictor_histogram}, \code{criterion_histogram}).}
  \item{output_files}{Character vector of paths written for CSV and PNG outputs.}
}
}
\description{
Runs a predictive bias analysis on a combined reference and focal group
dataset. Computes Gulliksen-Wilks tests, Cleary regression tests,
separate-group regressions, Fisher's z comparisons, residual metrics,
Levene tests, homoscedasticity diagnostics, and descriptive statistics.
Writes a CSV of results and PNG plots (primary visualization pipeline), and
returns a structured named list for in-session workflows. Set
\code{display_plots = TRUE} to also render plots in the active graphics device.
}
\examples{
\dontrun{
data_path <- system.file("extdata", "SampleData.csv", package = "iopsychology")
sample_data <- readr::read_csv(data_path, show_col_types = FALSE)

results <- PredBias(
  Combined = sample_data,
  x = "test",
  y = "criterion",
  output_file_name = "SampleOutput.csv",
  scatterplot_file_name = "SampleScatterPlot.png",
  predictor_histogram_file_name = "SamplePredictorHistogram.png",
  criterion_histogram_file_name = "SampleCriterionHistogram.png",
  display_plots = TRUE
)

results$gulliksen_wilks
results$cleary
results$differential_validity
results$plots$scatterplot
}
}
\seealso{
The original script is preserved in the repository history as
\code{PredBias Function.R}.
}
