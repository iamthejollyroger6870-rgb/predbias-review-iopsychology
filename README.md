# iopsychology

Industrial-organizational psychology tools for R.

## Installation

Install from GitHub with [devtools](https://devtools.r-lib.org/):

```r
# install.packages("devtools")
devtools::install_github("iamthejollyroger6870-rgb/predbias-review-iopsychology")
```

## Quick start

The package includes sample data in `inst/extdata/SampleData.csv`. Your input
data must include a `ref_foc` column with values `"a_reference"` and
`"b_focal"`.

```r
library(iopsychology)
library(readr)

data_path <- system.file("extdata", "SampleData.csv", package = "iopsychology")
sample_data <- read_csv(data_path, show_col_types = FALSE)

results <- PredBias(
  Combined = sample_data,
  x = "test",
  y = "criterion",
  output_file_name = "SampleOutput.csv",
  scatterplot_file_name = "SampleScatterPlot.png",
  predictor_histogram_file_name = "SamplePredictorHistogram.png",
  criterion_histogram_file_name = "SampleCriterionHistogram.png"
)

results$gulliksen_wilks
results$cleary
results$differential_validity
```

## PredBias

`PredBias()` runs predictive bias analyses including:

- Gulliksen-Wilks tests (slopes, intercepts, residual variance)
- Cleary regression tests (intercept, slope, and interaction)
- Separate-group regressions and Fisher's z correlation comparisons
- Residual metrics, Levene tests, and Breusch-Pagan homoscedasticity checks
- Group descriptives and effect sizes

It still writes the summary CSV and three PNG plots to the paths you provide
(PNG export remains the primary visualization pipeline). It also returns a
named list of tibbles so results can be assigned for downstream workflows:

- `results$gulliksen_wilks`
- `results$cleary`
- `results$differential_validity` (educational measurement / validity comparison)
- `results$all_results` (full one-row summary, same content as the CSV)
- `results$plots$scatterplot` (and histogram ggplot objects)

Set `display_plots = TRUE` to also render the plots in the active graphics
device (for example, the RStudio Plots pane). Default is `FALSE`.

## create_sim_dat

`create_sim_dat()` generates simulated reference/focal datasets for Monte Carlo
work. Fixed parameters must be single values; varying parameters can take
multiple values and produce separate CSV files for each combination.

```r
sim_results <- create_sim_dat(
  output_location = "C:/sim_output",
  reference_validity = c(0.1, 0.2),
  focal_validity = c(0.1, 0.2),
  focal_sd_y = seq(0.9, 1.1, by = 0.1),
  intercept_diffs = c(0.2, 0.3),
  D = 0.7,
  n = 5000,
  population_percentage = 0.5,
  iteration = 1,
  x_var_name = "test",
  y_var_name = "criterion"
)
```

Each run creates a dated folder such as `2026_08_20_1` containing
`simdat1.csv`, `simdat2.csv`, and a `parameter_key.txt` file mapping each
dataset to the parameters used.

## Dependencies

Installing from GitHub with `devtools`/`remotes` pulls CRAN dependencies
listed under `Imports` in `DESCRIPTION` automatically:

`broom`, `car`, `DescTools`, `dplyr`, `e1071`, `effsize`, `ggplot2`,
`lm.beta`, `lmtest`, `readr`, `tibble`, and `tidyr`.

Base R packages used by the package (`stats`, `grDevices`) ship with R and
do not need a separate CRAN install.

## Authors

- Anonymous Authors (masked for peer review)

## License

MIT
