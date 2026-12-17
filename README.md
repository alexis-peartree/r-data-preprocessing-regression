# Software Development Time | Data Preprocessing & Regression in R

**R · Statistical Modeling · Categorical Encoding · Data Transformations · Regression Diagnostics**

## Executive Overview

How do software-request priority, modification scope, and developer team size relate to development turnaround time? This project examines **1,237 software modification records** with R to demonstrate how preprocessing decisions influence the interpretation of regression models.

The goal is to show a transparent analytical workflow, not claim a production-ready delivery-time forecast.

## Project at a Glance

| Area | Approach |
| --- | --- |
| Outcome | `dev.days`, time to complete a software modification |
| Predictors | `priority`, `num.modifs`, `num.modules`, `team.size` |
| Categorical preparation | Factor levels and reference-category changes |
| Models | OLS, log-linear regression, log-log regression |
| Diagnostics | Histograms, Q-Q plots, residuals versus fitted values |
| Interpretation | Raw and standardized regression coefficients |
| Tools | R, Quarto, base `stats`, optional `lm.beta` |

## Key Analytical Findings

- **Priority Matters in the Baseline Specification.** Compared with High-priority tasks, Low-priority tasks were associated with about **20.64 additional development days**, holding other included predictors constant (reported p ≈ 0.00213). Releveling the factor changes the comparison baseline, not predictions.
- **Modeling Scale Matters.** Reported adjusted R² values were **0.0784** for original-scale OLS, **0.3177** for log-linear regression, and **0.3409** for log-log regression. Since OLS predicts `dev.days` but the transformed models predict `log(dev.days)`, these values **must not be ranked as directly comparable predictive performance**.
- **Scope and Staffing are Associated with Longer Durations.** In the original OLS model, an additional affected module was associated with about **3.13 days** and an additional team member with about **12.42 days**, controlling for included variables. These are associations, not causal effects.
- **Transformations Change Model Interpretation.** The log-log model gives proportional relationships for numeric variables; its reported `log(num.modules)` p-value was about **0.21**, highlighting the importance of interpreting the fitted specification rather than assuming every predictor remains significant.

*Numerical results reflect the original exercise report and should be reproduced by running the project locally. They are in-sample estimates, not independently validated forecasts.*

## Analytical Workflow

1. **Validate the Data:** check expected columns, missing observations, factor levels, and positive values before logarithms.
2. **Fit Baseline OLS:** model development days using priority, modification count, module count, and team size.
3. **Relevel Priority:** show how changing the reference category alters the meaning of coefficients.
4. **Inspect Diagnostics:** review development-time distribution, normal Q-Q plots, and residuals versus fitted values.
5. **Test Transformations:** fit log-linear and log-log alternatives, examine residuals, and interpret results on the correct scale.
6. **Compare Effect Sizes:** examine raw and standardized coefficients for predictors in the baseline model.

## 📊 Statistical Visualizations & Data Transformations

This project uses R to examine software development timelines, evaluate data distributions, and assess how preprocessing techniques influence regression modeling.

The visualizations demonstrate the importance of preparing data appropriately before developing predictive models.

### 1. Development Time Distribution | Histogram
<img width="727" height="552" alt="Development Time Histogram" src="https://github.com/user-attachments/assets/a2bcd831-0f8c-4e9b-9707-e2e24f93b77f" />

**Analytical Purpose:** Examine the distribution of software development completion times and identify potential skewness.

**Key Findings:**
- Development time exhibits a positively skewed distribution.
- Most software modifications are completed within shorter timeframes, while some require substantially longer development periods.
- Extreme observations suggest that traditional linear regression may not adequately capture the distribution of development time.

**Business Insight:**

Understanding the distribution of development timelines can help organizations identify unusually lengthy projects, evaluate operational efficiency, and improve resource planning.

The observed skewness motivates further investigation into whether logarithmic transformations improve model behavior.

### 2. OLS Regression | Residual Diagnostics
<img width="752" height="542" alt="OLS Residuals vs  Fitted" src="https://github.com/user-attachments/assets/0e8314ef-9a9b-456b-a5c6-a048f80330a7" />

**Analytical Purpose:** Evaluate the underlying assumptions of the Ordinary Least Squares (OLS) regression model.

**Key Findings:**
- Residual diagnostics indicate potential departures from normality.
- Patterns in residuals warrant additional investigation into model fit and error variability.
- The baseline model provides a reference point for evaluating alternative regression specifications.

**Business Insight:**

Regression diagnostics help determine whether traditional statistical models are appropriate for analyzing software development timelines.

Identifying potential model limitations before interpreting results supports more reliable analytical conclusions.

### 3. Data Transformation | Original vs. Log-Transformed Q-Q Plots
<img width="800" height="516" alt="Original vs  Log-Transformed Q-Q Plots" src="https://github.com/user-attachments/assets/9fd808ff-7ea6-430a-b4ea-452f3149647c" />

**Analytical Purpose:** Examine how logarithmic transformations affect the distributions of software development predictors.

**Variables Analyzed:**
- Number of modifications (`num.modifs`)
- Number of affected modules (`num.modules`)
- Development team size (`team.size`)

**Key Findings:**
- The original predictors exhibit deviations from normal distributions.
- Logarithmic transformations change the distributional characteristics of these variables.
- Transformations provide an alternative approach for modeling potentially nonlinear relationships.

**Business Insight:**

Data transformation is an important analytical technique when examining operational metrics with uneven distributions.

For software development analytics, transforming variables can help reveal relationships that may be difficult to interpret using their original scales.

However, predictor normality is not a requirement for OLS regression, and transformations should be evaluated based on model behavior rather than distribution shape alone.

### 4. Log-Log Regression | Model Diagnostics
<img width="756" height="581" alt="Log-Log Model Residual Diagnostics" src="https://github.com/user-attachments/assets/2ec974e2-cf5d-4df8-a46c-81c429f3629d" />

**Analytical Purpose:** Evaluate a regression model that applies logarithmic transformations to development time and selected numerical predictors.

**Key Findings:**
- The log-log model produced an adjusted R² of approximately 0.3409.
- The log-linear model produced an adjusted R² of approximately 0.3177.
- Both models use the logarithm of development time as the outcome, making their adjusted R² values comparable as in-sample fit statistics.
- Logarithmic transformations allow relationships between numerical predictors and development time to be interpreted proportionally.

**Business Insight:**

Log-log regression offers an alternative perspective on how project complexity and team size relate to development timelines.

Rather than focusing exclusively on absolute changes in development days, the model examines proportional relationships between variables.

Further residual diagnostics and out-of-sample validation are necessary before selecting a model for operational forecasting.

### Overall Analytical Takeaway

These visualizations demonstrate proficiency in:

- Exploratory data analysis and distribution assessment
- Data preprocessing and logarithmic transformations
- Regression diagnostics and model evaluation
- Categorical and continuous predictor analysis
- Statistical interpretation and analytical problem-solving

**Business Application:**

Understanding how project priority, modification complexity, and team size relate to development timelines can support better resource allocation, operational planning, and performance monitoring.

The project demonstrates a structured approach to transforming raw operational data into meaningful analytical insights while recognizing the importance of model assumptions and validation.

## Repository Contents

| File | Description |
| --- | --- |
| `README.md` | Project overview and business interpretation |
| `Software Development.R` | Executable R analysis script |
| `Software Development.qmd` | Reproducible Quarto analytical report |
| `SoftwareData.csv` | Input data|

## Reproduce the Analysis

1. Open RStudio or another R environment with Quarto installed.
2. Place permitted `SoftwareData.csv` in the same directory as the `.R` and `.qmd` files.
3. Run `software_development_analysis.R` or render `software_development_analysis.qmd` to HTML.
4. For standardized regression coefficients, optionally install the R package `lm.beta`; the analysis otherwise runs using base R.
5. Check the output and review all model diagnostics before relying on any estimate.

## Limitations and Opportunities

- **Associations are not causes.** Longer times associated with larger teams may reflect task complexity or how teams are assigned.
- **Model selection is not complete.** Compare out-of-sample results on a common, original *development-days* scale; appropriately back-transform log-model predictions.
- **Data governance matters.** Confirm that the course-provided CSV is allowed to be shared publicly and that it contains no confidential company information.

--

**Author:** Alexis Peartree
