# ==============================================================================
# Title: Data Quality Control & Missing Value Filtering in R
# Description: Demonstrates loading tabular data, identifying missing values 
#              using logical vectors, subsetting clean records, and validating 
#              data integrity using automated unit tests.
# ==============================================================================

# Load required libraries
if (!require(testthat, quietly = TRUE)) {
  install.packages("testthat")
  library(testthat)
}

# ------------------------------------------------------------------------------
# 1. Data Ingestion & Structural Validation
# ------------------------------------------------------------------------------
# Load dataset while assigning the first column as row identifiers
file_path <- "./data/DATA_SET_REFERENCE_2.csv"
ds2 <- read.csv(file_path, row.names = 1)

# Inspect dimensions and summary statistics to detect anomalies/NAs
cat("--- Raw Dataset Dimensions ---\n")
print(dim(ds2))

cat("\n--- Raw Dataset Summary ---\n")
print(summary(ds2))

# Automated integrity checks on raw data
test_that("Raw dataset meets structural expectations", {
  expect_equal(nrow(ds2), 1260)
  expect_equal(ncol(ds2), 9)
  expect_equal(class(ds2), "data.frame")
})

# ------------------------------------------------------------------------------
# 2. Missing Value Detection (Logical Indexing)
# ------------------------------------------------------------------------------
# complete.cases() returns TRUE for rows with zero missing values.
# Negating (!) creates a logical mask where TRUE = row contains >= 1 NA.
na.idx <- !complete.cases(ds2)

# Inspect the subset of problematic rows
cat("\n--- Rows Containing Missing Values (First 6) ---\n")
print(head(ds2[na.idx, ]))
cat(sprintf("\nTotal incomplete rows identified: %d out of %d\n", sum(na.idx), nrow(ds2)))

# Validate the logical index vector
test_that("Logical index vector is properly formatted", {
  expect_equal(class(na.idx), "logical")
  expect_equal(length(na.idx), nrow(ds2))
})

# ------------------------------------------------------------------------------
# 3. Data Cleaning & Subsetting
# ------------------------------------------------------------------------------
# Invert the NA mask (!na.idx) to retain only complete cases across all columns
ds2.noNA <- ds2[!na.idx, ]

# Verify that no NAs remain in the cleaned dataset
cat("\n--- Cleaned Dataset Summary ---\n")
print(summary(ds2.noNA))
cat(sprintf("\nFinal clean dataset dimensions: %d rows x %d columns\n", 
            nrow(ds2.noNA), ncol(ds2.noNA)))

# Optional: Export cleaned data for downstream analysis
# write.csv(ds2.noNA, "./data/DATA_SET_REFERENCE_2_CLEAN.csv", row.names = TRUE)
