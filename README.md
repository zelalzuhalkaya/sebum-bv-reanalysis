# Sebum BV Reanalysis

Code and supplementary data for:

**Individual baselines over population intervals: A biological variation 
reanalysis of sebum biomarkers in Parkinson's disease**

[Yazar isimleri] (2026)

## Overview

This repository contains the R scripts, lockfile, and analysis pipeline 
for an independent biological-variation-aware reanalysis of the 
MTBLS2266 sebum metabolomics dataset (Sinclair et al. 2021, Nat Commun).

The analysis includes:
- Reproducibility filtering (QC-based)
- Principal component analysis (PCA) for confounder characterization
- Biological variation (BV) parameter estimation: CVa, CVg, CVg/CVa ratio
- Index of Individuality (II) and Reference Change Value (RCV) calculation 
  across a CVi sensitivity range (10-50%)
- Independent PLS-DA reproduction of the original classification models 
  with permutation testing

## Data source

Raw and processed data: MetaboLights MTBLS2266  
https://www.ebi.ac.uk/metabolights/MTBLS2266

## Requirements

- R ≥ 4.5.0
- See `renv.lock` for full package dependency list

## How to run

```r
# Restore exact package environment
renv::restore()

# Run analysis pipeline in order
source("R/01_load_inspect.R")
source("R/02_explore_maf.R")
source("R/03_qc_filter.R")
source("R/04_pca.R")
source("R/05_bv_framework.R")
source("R/06_ii_rcv.R")
source("R/07_plsda_reproduction.R")
source("R/08_figures.R")
```

## Outputs

- `figures/` — Main manuscript figures (PNG + PDF)
- `supplementary_table_S1_BV_all_features.csv` — BV parameters for 
  all 2261 features

## Citation

If you use this code or analysis approach, please cite:

[Buraya paper'ın tam atfı, yayınlanınca]

## License

MIT License — see LICENSE file for details.
