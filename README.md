# Stratified Sampling using R Shiny

This repository contains an R Shiny application developed as part of the
Sampling–2 coursework. The objective of this assignment is to estimate the
population mean using stratified random sampling and to study different
sample allocation techniques.

---

## Objective
- To determine the required sample size for estimating the population mean
- To allocate samples across strata using:
  - Proportional Allocation
  - Neyman Allocation
  - Optimized Allocation considering cost and time

---

## Methodology
The population is divided into multiple strata. The total sample size is
computed based on confidence level and allowable sampling bias. The total
sample is then distributed across strata using proportional, Neyman, and
optimized allocation methods. The optimized allocation additionally considers
the cost and time of survey in each stratum.

---

## Implementation
- Developed using **RStudio**
- Interactive **R Shiny** application
- User-controlled inputs for confidence level and sampling bias
- Tabular and graphical visualization of allocation methods

---

## Files in this Repository
- `app.R` – R Shiny application code
- `report.html` / `report.pdf` – Assignment report
- `README.md` – Project description

---

## How to Run the Application
1. Install required package:
   ```r
   install.packages("shiny")
