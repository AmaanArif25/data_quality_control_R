# Data Quality Control & Logical Subsetting in R

## Research Question & Objective
**Research Question:** *How can we systematically identify, isolate, and remove incomplete records (`NA` values) from multi-variable experimental datasets without corrupting row-level sample identifiers or introducing downstream statistical bias?*

Many statistical models and machine learning algorithms fail or produce skewed results when encountering missing values (`NA`). The objective of this repository is to implement a reproducible preprocessing pipeline in R that:
1. Safely ingests raw tabular data while preserving sample row names.
2. Uses boolean logic (`logical` vectors) to flag incomplete observations.
3. Filters out corrupted rows while validating every transformation with unit tests (`testthat`).

---

## Repository Structure
```text
├── data/
│   └── DATA_SET_REFERENCE_2.csv    # Raw input dataset (1,260 rows x 9 columns)
├── scripts/
│   └── data_quality_control.R      # Main QC and unit-testing pipeline
└── README.md                       # Project documentation
```

---

## Methodology & R Concepts Demonstrated
* **Relational Data Ingestion (`read.csv`):** Explicitly maps index columns (`row.names = 1`) so metadata identifiers are not mistakenly treated as numeric/categorical variables.
* **Boolean Masking (`!complete.cases()`):** Generates a 1D `logical` vector matching the row length of the data frame (`1,260`), allowing vectorized row filtering without slow `for` loops.
* **Defensive Programming (`testthat`):** Embeds automated assertions (`expect_equal`) to verify data dimensions, object classes (`data.frame`, `logical`), and vector lengths at each pipeline stage.

---

## Expected Output & Results
When executing `data_quality_control.R`, the pipeline produces the following console outputs and data states:

1. **Raw Data Inspection (`ds2`):**
   * **Dimensions:** `1260` rows by `9` columns.
   * **Summary Output:** Displays min, median, mean, max, and quartile distributions for all 9 variables, explicitly highlighting the exact count of `NA's` present in three of the columns.
2. **Logical Masking (`na.idx`):**
   * **Type & Length:** Outputs a `logical` vector of length `1260`.
   * **Diagnostic Preview:** Prints the subset of rows (`ds2[na.idx, ]`) containing missing values, allowing manual inspection of whether missingness is random or systematic before deletion.
3. **Cleaned Dataset (`ds2.noNA`):**
   * **Dimensions:** Retains all `9` columns with a reduced row count (`1260 - sum(na.idx)` rows).
   * **Verification:** Running `summary(ds2.noNA)` confirms **zero `NA` values** remain across all variables, certifying the dataset is ready for downstream statistical analysis.
4. **Unit Test Validation:**
   * All `test_that()` blocks pass silently, confirming structural integrity throughout the cleaning workflow.

---

## How to Run
1. Clone this repository:
   ```bash
   git clone https://github.com
   ```
2. Ensure `./data/DATA_SET_REFERENCE_2.csv` is present in your working directory.
3. Run the script in R or RStudio:
   ```r
   source("scripts/data_quality_control.R")
   ```
