crop_model<- function(data, crop_name) {
  crop_data <- filter(data, crops == crop_name)
  lm(log(yield) ~ night_count + annual_eto + year + water_class, data = crop_data)
}