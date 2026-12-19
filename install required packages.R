### Install packages required to run PredBias.
### Works on Windows, macOS, and Linux.
### Prefer installing the iopsychology package from GitHub when possible:
###   remotes::install_github("iamthejollyroger6870-rgb/predbias-review-iopsychology")
### That path resolves dependencies automatically from DESCRIPTION Imports.
### Use this script for the legacy source-script workflow, or to pre-install
### the same CRAN packages the package Imports.

required_packages <- c(
  "broom",
  "car",
  "DescTools",
  "dplyr",
  "e1071",
  "effsize",
  "ggplot2",
  "lm.beta",
  "lmtest",
  "readr",
  "tibble",
  "tidyr"
)

### Optional helpers used only by the legacy PredBias Function.R workflow
### (not required when using the installed iopsychology package).
legacy_optional_packages <- c(
  "haven",
  "MASS",
  "openxlsx",
  "readxl",
  "rootSolve",
  "stringr",
  "tidyverse"
)

packages_to_install <- unique(c(required_packages, legacy_optional_packages))

missing_packages <- packages_to_install[
  !packages_to_install %in% rownames(installed.packages())
]

if (length(missing_packages) > 0) {
  ## Depends/Imports/LinkingTo only -- avoids pulling Suggests trees that
  ## commonly fail or take a long time on fresh Windows/macOS/Linux installs.
  install.packages(
    missing_packages,
    dependencies = c("Depends", "Imports", "LinkingTo")
  )
} else {
  message("All required packages are already installed.")
}
