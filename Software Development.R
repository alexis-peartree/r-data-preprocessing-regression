# Software Development Time | Data Preprocessing and Regression
# Alexis Peartree | Portfolio adaptation of an academic exercise
# Run from the directory containing SoftwareData.csv

required_columns <- c('dev.days', 'priority', 'num.modifs', 'num.modules', 'team.size')
swd <- read.csv('SoftwareData.csv', stringsAsFactors = TRUE)
stopifnot(all(required_columns %in% names(swd)))
swd <- swd[complete.cases(swd[, required_columns]), ]
stopifnot(nrow(swd) > 0)
for (col in c('dev.days', 'num.modifs', 'num.modules', 'team.size')) {
  stopifnot(all(is.finite(swd[[col]])), all(swd[[col]] > 0))
}
swd$priority <- factor(swd$priority)
stopifnot(all(c('High', 'Low', 'Medium', 'VeryHigh') %in% levels(swd$priority)))

# 1. Categorical predictors and reference levels
print(levels(swd$priority))
print(class(swd$priority))
swd$priority <- relevel(swd$priority, ref = 'High')
lm.fit <- lm(dev.days ~ priority + num.modifs + num.modules + team.size, data = swd)
print(summary(lm.fit))

swd.low <- swd
swd.low$priority <- relevel(swd.low$priority, ref = 'Low')
lm.fit.rlv <- lm(dev.days ~ priority + num.modifs + num.modules + team.size, data = swd.low)
print(summary(lm.fit.rlv))

# 2. Distribution checks and residual diagnostics
hist(swd$dev.days, main = 'Development Time Distribution', xlab = 'Development days')
qqnorm(swd$dev.days, main = 'Development Days: Normal Q-Q'); qqline(swd$dev.days)
plot(lm.fit, which = 1)  # Residuals versus fitted
plot(lm.fit, which = 2)  # Normal Q-Q of residuals

# 3. Transformations
lm.fit.log <- lm(log(dev.days) ~ priority + num.modifs + num.modules + team.size, data = swd)
print(summary(lm.fit.log))
plot(lm.fit.log, which = 1)
plot(lm.fit.log, which = 2)

# Raw and logged predictors; positivity has been verified above
old.par <- par(mfrow = c(3, 2))
for (col in c('num.modifs', 'num.modules', 'team.size')) {
  qqnorm(swd[[col]], main = paste(col, 'Q-Q')); qqline(swd[[col]])
  qqnorm(log(swd[[col]]), main = paste('log(', col, ') Q-Q', sep = ''))
  qqline(log(swd[[col]]))
}
par(old.par)

lm.fit.loglog <- lm(log(dev.days) ~ priority + log(num.modifs) +
                      log(num.modules) + log(team.size), data = swd)
print(summary(lm.fit.loglog))
plot(lm.fit.loglog, which = 1)
plot(lm.fit.loglog, which = 2)

# Descriptive model-fit summary. The original and logged outcomes are
# different scales, so their adjusted R-squared values are NOT directly
# comparable measures of prediction quality.
model_summary <- data.frame(
  model = c('OLS', 'Log-linear', 'Log-log'),
  modeled_response = c('dev.days', 'log(dev.days)', 'log(dev.days)'),
  adjusted_R2 = c(summary(lm.fit)$adj.r.squared,
                  summary(lm.fit.log)$adj.r.squared,
                  summary(lm.fit.loglog)$adj.r.squared)
)
print(model_summary)

# 4. Standardized coefficients with optional lm.beta package
if (requireNamespace('lm.beta', quietly = TRUE)) {
  lm.fit.std <- lm.beta::lm.beta(lm.fit)
  print(summary(lm.fit.std))
} else {
  message('Install the optional lm.beta package to display standardized coefficients.')
}
