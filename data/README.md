# Data: Wine Quality

## Source

- **Dataset:** Wine Quality
- **Source:** UCI Machine Learning Repository
  - <https://archive.ics.uci.edu/dataset/186/wine+quality>
- **Donated:** 6 October 2009
- **Original study:** P. Cortez, A. Cerdeira, F. Almeida, T. Matos and J. Reis,
  *"Modeling wine preferences by data mining from physicochemical properties"*,
  Decision Support Systems, 47(4): 547–553, 2009.

## Provenance

The data covers **red and white variants of Portuguese "Vinho Verde" wine**
from the north of Portugal. Due to privacy and logistic constraints, only
physicochemical (input) and sensory (output) variables are included, there is
no information on grape variety, brand, or selling price.


Combined: **6,497 samples × 12 variables** (11 chemical + 1 quality score).

## Variables

**Inputs (11 physicochemical tests):**

| # | Variable | Units | Notes |
|---|---|---|---|
| 1 | fixed acidity | g(tartaric acid)/dm³ | non-volatile acids |
| 2 | volatile acidity | g(acetic acid)/dm³ | acids that evaporate easily |
| 3 | citric acid | g/dm³ | adds freshness |
| 4 | residual sugar | g/dm³ | sugar after fermentation |
| 5 | chlorides | g(sodium chloride)/dm³ | salt content |
| 6 | free sulfur dioxide | mg/dm³ | active form of SO₂ |
| 7 | total sulfur dioxide | mg/dm³ | free + bound SO₂ |
| 8 | density | g/cm³ | weight relative to water |
| 9 | pH |   | acidity on a 0–14 scale |
| 10 | sulphates | g(potassium sulphate)/dm³ | preservative additive |
| 11 | alcohol | % vol. | ethanol content |


## How the data is used in this project

The analysis in [`../wine_quality_analysis.R`](../wine_quality_analysis.R) treats
this as an **exploratory multivariate problem**, not a prediction task:

1. Red and white files are combined, with a `type` column added.
2. Quality scores are grouped into three ordered bands:
   **Low** (3–5), **Medium** (6), **High** (7–9) — following the quartile
   structure of the score.
3. All 11 chemical variables are **standardised** before any distance- or
   variance-based method (PCA, clustering, LDA), because they are on very
   different scales (e.g. total SO₂ reaches hundreds, density is close to 1).

## Data quality notes

- **No missing values** in either file.
- **`;`-separated**, not comma-separated. Use `read.csv(..., sep = ";")`.
- **Class imbalance:** quality is ordered but not balanced. most wines score
  5 or 6, with very few at the extremes (3–4 and 8–9). This is why the
  quality group LDA performs far worse than the red vs. white LDA.
- **Outliers:** residual sugar and total SO₂ have heavy right tails. These are
  genuine measurements, not errors (do not remove them without justification).

## Licence and attribution

The dataset is distributed by UCI for research and educational use. If you
reuse it, cite the original paper:

> Cortez, P., Cerdeira, A., Almeida, F., Matos, T., & Reis, J. (2009).
> Modeling wine preferences by data mining from physicochemical properties.
> *Decision Support Systems*, 47(4), 547–553.

This repository's **code** is licensed under the MIT License (see
[`../LICENSE`](../LICENSE)); the **data** remains under its original terms.
