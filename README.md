# Who Drives Electric in Washington? Spatial Regression of EV Ownership in R

**Question:** Why do some Washington neighborhoods have many electric vehicles (EVs) and others very few? Do EV benefits reach lower-income neighborhoods?

**Answer:** Neighborhoods with more poverty and more renters have fewer EVs, even after accounting for location and access to public chargers. A model that ignored location overstated the poverty effect about 3× and got the renter effect backwards.

Built in **R** with `sf`, `tidyverse`, `spdep` and `spatialreg`. This is a follow-up to my [wa-ev-equity](https://github.com/shaerlimtiaco/wa-ev-equity) project, which built the dataset.

![Model 2 residual map](outputs/model2_residuals_map.png)

## Data

- **1,770 Washington census tracts** (neighborhood-sized areas of about 4,000 people), in WGS 84.
- **EVs:** WA Department of Licensing EV registrations, summed by tract (303,444 EVs).
- **Population and demographics:** U.S. Census (7,740,984 people), including percent in poverty and percent renters.
- **Chargers:** public charging ports per 10,000 residents.
- The data file comes from the `outputs/` folder of [wa-ev-equity](https://github.com/shaerlimtiaco/wa-ev-equity). It isn't stored in this repo. To run the script, copy `ev_equity_tracts.geojson` into a `data/` folder.

**QA checks:** After loading, I confirmed the tract count, coordinate system, EV total and population total against the original project. One tract has no renter data, so the models use 1,769 tracts.

## Method, step by step

1. **Explore the data.** EV rates are right-skewed: the median is 28.9 EVs per 1,000 people, but the maximum is 462.5. The top tract (1,556 EVs for 3,364 residents) most likely reflects a fleet registered there, not household ownership, so it was kept and explained rather than deleted.
2. **Model 1: simple regression** (EVs per 1,000 vs. poverty). Each extra point of poverty goes with 1.3 fewer EVs per 1,000. It explains 27% of the variation, but the straight line predicts *negative* EVs in the poorest tracts, so it's the wrong shape.
3. **Model 2: log regression** with poverty, renters and chargers. It explains 47% of the variation. I used `log1p()` because some tracts have 0 EVs or 0 chargers.
4. **Spatial check.** A map of Model 2's errors showed clear clustering: it over-predicted EVs across rural Eastern and Central Washington and under-predicted around Puget Sound. **Moran's I = 0.45 (p < 0.001)** confirmed neighboring tracts have similar errors, so Model 2's results were overconfident.
5. **Model 3: spatial error model** (`spatialreg::errorsarlm`, queen-contiguity neighbors). It accounts for the fact that neighboring tracts share unmeasured traits.
6. **Check the fix.** Running Moran's I again on Model 3's errors gives **−0.09 (p = 1)**: the clustering is gone, so Model 3's results can be trusted where Model 2's could not.

## Results

| Factor | Model 2 (ignores location) | Model 3 (spatial) |
|---|---|---|
| +1 point of poverty | −4.5% EVs per person | **−1.3%** |
| +1 point of renters | +0.3% | **−0.9%** |
| Twice as many chargers per person | +5.1% | **+4.3%** |
| Fit (AIC, lower is better) | 3,250 | **2,103** |

All effects are statistically significant (p < 0.001). Spatial dependence is strong (lambda = 0.82).

**What this means:**
- **Poverty matters, but less than the simple model said.** Comparing two tracts that are alike otherwise, a tract with 10 more points of poverty has about 12% fewer EVs per person.
- **The renter effect flipped.** In Model 2, renters seemed to go with *more* EVs because high-renter tracts are mostly in well-off urban areas like Seattle. Once location is accounted for, renters go with *fewer* EVs, which fits the difficulty of charging at home without a garage or driveway.
- **Chargers and EVs go together, but this doesn't show cause.** Chargers tend to be built where EVs already are.

## Limitations

- Registrations count where cars are registered, which includes fleets, not only household cars.
- The models leave out income, commute distance and housing type, which likely explain some of the remaining place effect.
- These are associations, not causes.

## Files

- `analysis.R`: the full analysis, Steps 4–9
- `outputs/model2_residuals_map.png`: map of Model 2's errors
- `outputs/poverty_vs_evs.png`: scatter plot of poverty vs. EV rate
- `outputs/model_comparison.csv`: coefficients from Models 2 and 3
- `outputs/model3_summary.txt`: full spatial model output

## How to run

1. Install R and RStudio, then run `install.packages(c("tidyverse", "sf", "spdep", "spatialreg"))`.
2. Copy `ev_equity_tracts.geojson` into `data/`.
3. Open `wa-ev-equity-r.Rproj` in RStudio and run `analysis.R`.
