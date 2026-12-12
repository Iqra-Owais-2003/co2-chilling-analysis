# Chilling and CO2 uptake in Quebec and Mississippi plants

An R project to analyze if the chilling treatment influences CO2 uptake differently in grass plants (*Echinochloa crus-galli*) from Quebec and Mississippi.

**Read the report:** https://iqra-owais-2003.github.io/co2-chilling-analysis/

## Question

Is the effect of chilling treatment on CO2 uptake dependent on the origin of plants?

## Data

The CO2 dataset in R: total of 12 plants (6 from Quebec and 6 from Mississippi, with half of the individuals from both origins treated with chilling), each measured at seven different CO2 concentrations. Soure: Potvin, C., Lechowicz, M. J. and Tardif, S. (1990) “The statistical analysis of ecophysiological response curves obtained from experiments involving repeated measures”, *Ecology*, 71, 1389–1400.

## Methods

- All 12 plants measured at the highest CO2 concentration (1000mL/L), giving one independent value per plant.
- Two-way ANOVA and Tukey's test to investigate whether the effect of chilling is dependent on plant's origin and which groups really differ.
- Analysis done in R using the tidyverse packages and figures made with ggplot2.

## Main findings

At 1000 mL/L, the chilling treatment significantly lowered CO2 uptake in Mississippi plants (p = 0.006) but not in Quebec plants (p = 0.82). The interaction between the treatment and the origin of plants was found to be significant (p = 0.024). 

## Files

- `analysis.R`: R script (ANOVA, Tukey's test, figures)
- `figure1.png`, `figure2.png`: figures portrayed in the report
- `index.html`: the rendered report
- `index.qmd`: the report soure (Quarto)

## How to reproduce

1. Install R, RStudio, and Quarto, and then install the tidyverse packages (`install.packages("tidyverse")`) in R.
2. Download this repository and open `index.qmd` in RStudio.
3. Click **Render**.

## Tools

R, tidyverse, ggplot2, Quarto

## Author

Iqra Owais
