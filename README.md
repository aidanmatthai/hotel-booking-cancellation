# Predicting Hotel Booking Cancellations

## Executive Summary

Can hotels use information they already have at booking to identify reservations likely to cancel? I analyzed booking records from a city hotel and a resort hotel in Portugal and tested the models on later bookings. The best-performing model flagged about 9 in 10 cancellations, and just over half of the reservations it flagged actually canceled. Hotels could utilize low-cost automated confirmation reminders to give guests a chance to cancel sooner and staff more time to resell rooms.

[Read the full rendered report](https://aidanmatthai.github.io/hotel-booking-cancellation/)

## Reproduce the report

Clone the repository and run these commands in R from the repository root. Rendering requires Pandoc, which is included with RStudio.

```r
install.packages(c(
  "rmarkdown", "knitr", "dplyr", "ggplot2", "readr", "patchwork",
  "xgboost", "pROC", "Matrix", "glmnet", "ranger", "scales"
))
source("build.R")
```

The build script retrieves the Hotel Booking Demand data from [TidyTuesday](https://github.com/rfordatascience/tidytuesday/tree/master/data/2020/2020-02-11) and renders [the R Markdown source](stat796-gradproject-aidan.Rmd) to `docs/index.html`.
