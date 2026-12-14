# **Are San Joaquin County's Top Crops Vulnerable to Cold Nights?**

<img width="2560" height="1920" alt="01KXKGW317NF2WW7BJC29M719B" src="https://github.com/user-attachments/assets/d441f332-33c0-433e-8b22-1e140530034d" />

Source:[[Agnomy Inc:](https://agnomy.com/blog/california-tomato-harvest-2026)] 

#### Author: 
Karla Ramos [[GitHub Profile](https://github.com/Karlavramos)]

## General Summary

The purpose of this analysis is to explore how often nighttime temperatures have dropped below approximate crop damage thresholds, and whether those cold nights are associated with changes in crop yield. I focus on the crops with some of the biggest impact on San Joaquin County's local economy, which are also a source of employment for many people.

Blog post website: https://karlavramos.github.io/sjcounty-night-temp-crop-yields/reports/blog-post.html


## Repository Contents

```{r}

sjcounty-night-temp-crop-yields/
├── README.md        # Project overview
├── _quarto.yml      
├── .gitignore       
├── R/               # R scripts for data cleaning, modeling, and figures
├── reports/         # Quarto (.qmd) reports and rendered output
│   └── blog/        # Blog post write-up of the analysis
└── scratch/         # Exploratory work, not part of the final analysis

```

## Data

**Crop Yields:**
The `crop_yields` data was downloaded from Core on Agriculture, Logistics, and Globalization (CalAg), a UC Davis Department of Agricultural and Resource Economics and UC ANR extension research lab. They have compiled County Agricultural Commissioner Reports from 1928–2025. 

**Temperature thresholds:**
I gathered the values for `crop_thresholds` data temperature at which damage begins for each crop from published sources and compiled these thresholds into a CSV file. Look more into each source in the `source_url` column. 

**Raw Daily Temperature (°F):**
Daily minimum temperature was downloaded from NOAA National Centers for Environmental information, Climate at a Glance: County Time Series. It was filtered on the website to include minimum temperature for (date range) in the San Joaquin County. 

**Night Counts:** 
The night_temp data is created by passing the daily temperature data through a `for` loop that counts for each crop, how many nights per year were at or below that crop's cold threshold, then stacks the results into one table.

**Evapotranspiration (inches per day):**
Daily ETo data was sourced from The California Irrigation Management Information System (CIMIS), specifically weather monitor #70 Manteca because it is active and has the most data available Data from 1987. 

**Water Year Class:** 
Water Year Hydrologic Classification Indices data was sourced from the Department of Water Resources based on measured San Joaquin River runoff (in million acre-feet) of natural water production. It is then classified into categories listed below: 

    San Joaquin Valley Water Year Hydrologic Classification:
    Year Type:      Water Year Index:
    Wet             Equal to or greater than 3.8
    Above Normal    Greater than 3.1, and less than 3.8
    Below Normal    Greater than 2.5, and equal to or less than 3.1
    Dry             Greater than 2.1, and equal to or less than 2.5
    Critical        Equal to or less than 2.1

For my analysis, I regrouped for Wet, Normal[Above Normal & Below Normal], and Dry[Dry & Critical] for `water_year_class` dataset.

## References

California Department of Water Resources. (n.d.). CIMIS - California irrigation management information system. Ca.Gov. Retrieved December 11, 2026, from https://cimis.water.ca.gov/stations/station-list

Crops | Fruit & Nut Research & Information Center. (2025). Ucdavis.Edu. https://fruitsandnuts.ucdavis.edu/crops

Daniels, J. (2018, February 23). Freeze leaves California’s almond growers fearing “significant” damage. CNBC. https://www.cnbc.com/2018/02/23/freeze-leaves-californias-almond-growers-fearing-significant-damage.html

Frosts, S. (2023, May 3). SJV trees and vines. SJV Trees and Vines. https://www.sjvtandv.com/blog/passive-measures-to-reduce-impacts-of-late-spring-frosts

Harter, M. (2009). Blueberries in your garden. University of California Cooperative Extension. https://ucanr.edu/sites/default/files/2011-06/111737.pdf

(2010, March 9). Orchard tasks to help prevent frost damage. The Almond Doctor. https://www.thealmonddoctor.com/blog/orchard-tasks-to-help-prevent-frost-damage

Pathak, T., Maskey, M., Dahlberg, J., Kearns, F., Bali, K., & Zaccaria, D. (2018). Climate change trends and impacts on California agriculture: A detailed review. Agronomy, 8(3), 25. https://doi.org/10.3390/agronomy8030025

Program, S. I. (2026). Freezing and frost damage to walnut. UC Statewide IPM Program (UC IPM). https://ipm.ucanr.edu/home-and-landscape/freezing-and-frost-damage-to-walnut/

San Joaquin County. (n.d.). San Joaquin County 2025 crop report. Retrieved December 11, 2026, from https://www.sjgov.org/docs/default-source/agricultural-commissioner-documents/croprpt-archive/2020to2029/sjc_cr2025.pdf?sfvrsn=6f5b1997_1

Statewide IPM Program, Agriculture and Natural Resources, University of California Regents of the University of California. (2026). Freezing and frost damage to Almond. UC Statewide IPM Program (UC IPM). https://ipm.ucanr.edu/home-and-landscape/freezing-and-frost-damage-to-almond/

Tobias, M., & Food Gardening Specialists. (2019). Vegetable planting summary for Sonoma County. Master Gardeners of Sonoma County. https://ucanr.edu/sites/default/files/2021-01/30787.pdf

Tomato problems. (2025, December 7). UC Agriculture and Natural Resources. https://ucanr.edu/site/uc-master-gardeners-placer-county/article/tomato-problems

Veronica. (2012, September 14). Pruning blueberries (frost protection section) [Cultural practices guide]. https://ucanr.edu/sites/default/files/2012-09/153061.pdf

Woodyard, C. (2026, May 15). Cherry crop damage worse than feared: San Joaquin County declares 2nd disaster. Stocktonia. Stocktonia News. https://stocktonia.org/news/business/2026/05/15/cherry-crop-damage-disaster-declaration-san-joaquin-county/

## Acknowledgments

This analysis was completed as part of [EDS 222: Statistics for Environmental Data Science](https://eds-222-stats-f26.github.io/)], Master of Environmental Data Science, UC Santa Barbara.
