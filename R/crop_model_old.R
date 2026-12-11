library(tidyverse)
library(dplyr) 

crop_model_old <- function(crop_nights, crop_name) {
  yields <- crop_yields |>
    filter(county == "San Joaquin", crops == crop_name) |>
    select(year, yield, crops)

  model_data <- crop_nights |>
    inner_join(yields,     by = "year") |>
    inner_join(eto_in,     by = "year") |>
    inner_join(water_year_type, by = "year") |>
    filter(year >= 1995, year <= 2025)

  model_results <- lm(yield ~ night_count + avg_yr_eto + water_class, data = model_data)
  return(summary(model_results))
}
