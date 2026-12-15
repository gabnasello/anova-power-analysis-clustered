# ANOVA power analysis for clustered units

[![Binder](https://mybinder.org/badge_logo.svg)](https://mybinder.org/v2/gh/gabnasello/anova-power-analysis-clustered/HEAD?labpath=anova_power_analysis.ipynb)

A small Python notebook that computes the number of animals needed for a multi-group experiment
with a continuous outcome (expressed in %), using an a priori omnibus one-way ANOVA
(equivalent to G\*Power, "F tests – ANOVA: fixed effects, omnibus, one-way") and a manually
added design effect for several measurement units per animal.

## Method

1. **Effect size (minimal-range assumption).** Two group means differ by Δ and all other groups sit
   at the midpoint, so Cohen's f = Δ / (SD · √(2k)), with k the number of groups.
2. **Units per group** from the ANOVA F test (`statsmodels.stats.power.FTestAnovaPower`) at the
   chosen α and power.
3. **Design effect** for clustering of units within an animal:
   deff = 1 + ICC · (n_clus − 1).
4. **Animals needed** = ceil(units × deff / n_clus).
5. **Animals to enrol** = ceil(animals needed / (1 − DROPOUT)).

The notebook runs three analyses on overlapping subsets of groups. Groups that appear in more than
one analysis take the largest sample size required, and one group is treated as a descriptive
control outside any test.

## Parameters (edit in the notebook)

| Parameter | Meaning | Default |
|---|---|---|
| `DELTA` | Difference to detect between two groups (percentage points) | 10 |
| `SD` | Assumed within-group SD (percentage points) | 7 |
| `ALPHA` | Significance level (two-sided) | 0.05 |
| `POWER` | Desired power | 0.80 |
| `ICC` | Intraclass correlation between units of the same animal | 0.05 |
| `N_CLUS` | Units per animal | 2 |
| `DROPOUT` | Fraction of enrolled animals expected to be lost before analysis (0.10 = 1 animal in 10) | 0 |
| `N_GROUP_7` | Animals in the descriptive control group | 4 |

`DROPOUT` does not change the power calculation; it only increases the number of animals enrolled
so that enough remain at the end.

> The default `DELTA` and `SD` are illustrative. Replace them with values from pilot data or the
> literature.

## Run it

### Binder (no installation)

Click the Binder badge above. The environment is built from the `Dockerfile`
(`quay.io/jupyter/base-notebook:lab-4.7.0` + `statsmodels`).

### Docker (local)

```bash
docker build -t anova-power .
docker run --rm -p 8888:8888 anova-power
```

Open the URL printed in the terminal.

### Local Python environment

```bash
python -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt jupyterlab
jupyter lab anova_power_analysis.ipynb
```

## Dependencies

- Python 3.11 or later
- [statsmodels](https://www.statsmodels.org/) (installs NumPy, SciPy and pandas as dependencies)
- `math` (Python standard library, nothing to install)

## Limitations

- The omnibus F test checks for any difference among groups; it does not directly power pairwise
  post-hoc comparisons.
- The design effect assumes equal cluster sizes and a single ICC for all groups.
- Dropout is assumed random and equal across groups.

## License

MIT, see [LICENSE](LICENSE).
