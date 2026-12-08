# Wine Quality — Multivariate Analysis

Exploratory multivariate analysis of 6,497 wine samples (1,599 red, 4,898 white),
using **PCA, hierarchical clustering, K-means, and Linear Discriminant Analysis**
in R. Completed as part of STA8X02 (Multivariate Analysis), BSc Honours in
Mathematical Statistics, University of Johannesburg.

![PCA scores coloured by wine type](images/Rplot.png)

## The dataset

- **6,497 wines** × 11 chemical variables + quality score (3–9) + type (red/white)
- Source: [UCI Machine Learning Repository — Wine Quality](https://archive.ics.uci.edu/dataset/186/wine+quality)
- Red: 1,599 · White: 4,898
- All variables standardised before distance- or variance-based methods

## Methods

| Technique | Purpose |
|---|---|
| Descriptive stats & correlation | Understand scale differences and collinearity |
| PCA (scaled) | Reduce 11 correlated variables to uncorrelated components |
| Hierarchical clustering (Ward) | Find natural groupings without labels |
| K-means (k = 3) | Confirm structure and profile clusters |
| LDA | Classify wine type and quality group from chemistry |

## 🔍 Key findings

1. **Red and white wines are chemically distinct.** PCA shows clean separation
   along PC1 (27.5% variance) — a sulphur dioxide / sugar / volatile acidity axis.
   PC2 (22.7%) is an alcohol-vs-density axis and does **not** separate the types.

2. **Clustering recovers the red/white split without labels.** Ward linkage
   puts 1,578 of 1,599 reds into one cluster. K-means reveals a second structure:
   white wines split into a **dry high-alcohol cluster** and a **sweet low-alcohol
   cluster** — a finding the type label alone hides.

3. **Wine type is predictable from chemistry; quality is not.**

4. **Collinearity is real.** Free and total sulphur dioxide correlate at 0.72;
   density and alcohol at −0.69. PCA is justified, not decorative.

## Structure
```text
wine-quality-multivariate-analysis/
├── wine_quality_analysis.R # full analysis R script
├── data/ # raw CSVs
├── report/ # full written report (PDF)
└── images/ # figures
```
