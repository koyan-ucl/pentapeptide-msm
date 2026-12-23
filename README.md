# Markov state modelling of pentapeptide conformational dynamics

A computational biophysics portfolio project using a public benchmark dataset of 25 independent 500 ns pentapeptide MD trajectories (12.5 μs aggregate sampling). The aim was to develop and critically evaluate a transferable Markov state model (MSM) workflow.
Developed a molecular dynamics analysis workflow for constructing and evaluating Markov state models using 12.5 μs of pentapeptide simulation data. The workflow includes VAMP-2-based feature selection, time-lagged independent component analysis, reversible MSM estimation, PCCA+ coarse-graining, independent validation, bootstrap uncertainty analysis, free-energy calculations, mean first passage times and transition path theory. The resulting macrostates were characterised in terms of residue-specific backbone conformations.

![Joint torsional conformations](figures/figure_20.png)

## Results at a glance

- Backbone torsions outperformed backbone distances and aligned Cartesian coordinates in the VAMP-2 feature comparison.
- A four-dimensional tICA representation and 75 k-means microstates were used. A reversible MSM with 1 ns lag retained all 75 states in one connected set.
- A five-state PCCA+ partition gave an empty hard-assigned state, so the final partition used four hard macrostates.
- Estimated hard-state equilibrium populations were 0.45%, 1.64%, 2.07%, and 95.85%. The four states have distinct joint backbone φ sign patterns for LEU2, ALA3 and LEU4.
- In the held-out test data, persistence of the dominant state was represented well, but the rare states showed appreciable Chapman–Kolmogorov discrepancies. Of 100 trajectory bootstrap fits, 94 succeeded and six failed.
- Transition path theory estimated that the two leading decomposed pathways from state 0 to state 2 pass through state 3, accounting for approximately 87.5% of total reactive flux.

The benchmark illustrates the entire analysis workflow and the importance of validation rather than a claim that rare-event kinetics are quantitatively converged. Times and populations apply to this implicit-solvent MD model.

## Repository organisation

```
pentapeptide_msm_report.tex        LaTeX manuscript
pentapeptide_msm_report.pdf        Compiled 18-page technical report
pentapeptide_msm_presentation.pptx Editable 20-slide presentation
figures/                          Original notebook figures, converted to PNG
results/                          Transcribed summary tables and settings
notebooks/                        Place the original executed Jupyter notebook here
Makefile                          Rebuild the LaTeX report
```

The report includes the interpretation and limitation at every analysis stage and detailed references. The PowerPoint includes the original plots and editable text and summary tables. The figure files preserve the plotted results, not the underlying time-series data. The summary CSVs are transcribed from supplied tables or rounded values explicitly labelled in the report.

## Dataset and attribution

- [mdshare pentapeptide benchmark](https://markovmodel.github.io/mdshare/pentapeptide/), 300 K, GROMACS, Langevin dynamics, GBSA implicit solvent, 100 ps saved-frame interval.
- The simulations were produced by the benchmark dataset providers; this project is a kinetic analysis of the deposited trajectories.
- Cite Scherer et al., *J. Chem. Theory Comput.* 11, 5525–5542 (2015), [10.1021/acs.jctc.5b00743](https://doi.org/10.1021/acs.jctc.5b00743).
- For the method: Hoffmann et al., [Deeptime](https://doi.org/10.1088/2632-2153/ac3de0); Prinz et al., [MSM generation and validation](https://doi.org/10.1063/1.3565032); Noé et al., [transition path theory for folding pathways](https://doi.org/10.1073/pnas.0905466106). See the report for additional references.

Raw trajectories are not redistributed. Obtain them from mdshare and check the original dataset's terms before redistribution.

## Analysis configuration

| Setting | Value |
|---|---|
| Training / validation / test | 17 / 4 / 4 whole trajectories |
| Split seed | 42 |
| Time between frames | 0.1 ns |
| Feature candidates | sin/cos backbone dihedrals; backbone distances; aligned Cartesian coordinates |
| Selected feature | backbone torsions |
| tICA lag / dimension | 0.5 ns / 4 |
| tICA scaling | kinetic map |
| Microstate clusters | 75 |
| Cluster training stride | 5 frames |
| MSM lag | 1 ns (10 frames) |
| Estimator | reversible maximum likelihood |
| Macrostate assignment | PCCA+; argmax membership, 4 states |
| Bootstrap | 100 whole-training-trajectory replicates, fixed state partition |
| Test horizon | up to 20 ns |
| Temperature for free energies | 300 K |

### Reproducing the analysis

The original analysis was executed in Jupyter using MDAnalysis, Deeptime, scikit-learn, NumPy, pandas, Matplotlib, seaborn and mdshare. Exact installed versions were not supplied for this report. The project records the main settings but **does not yet include the executed notebook, trajectory files, environment lockfile or complete train/validation split JSON**. It is a documentation package, not a standalone rerunnable scientific pipeline until those files are added.

1. Place the original notebook in `notebooks/`.
2. Copy the saved `dataset_split.json` into the repository (excluding any absolute local paths or private information).
3. Export the environment from the workstation; review it and retain the versions necessary to reproduce the analysis.
4. Download the source trajectories from mdshare into a local `data/` directory. Keep trajectory and feature-cache files out of Git.
5. Run the notebook from top to bottom; verify the generated figures and results against the report.

The four independent test files were 01, 08, 13 and 22 (see `results/test_coverage.csv`). Keep the holdout set unchanged when testing the current model. New model tuning requires separate validation and, ideally, a new untouched test set.

## Build the report

With LaTeX (TeX Live including the usual `geometry`, `graphicx`, `amsmath`, `booktabs`, `hyperref`, `lmodern`, `microtype` and `fancyhdr` packages):

```bash
make
# or:
latexmk -pdf pentapeptide_msm_report.tex
# alternative:
tectonic pentapeptide_msm_report.tex
```

Build from the repository root to resolve the figure paths.

## Limitations and next steps

Further sampling is needed for rare states, particularly state 0. Bootstrap intervals are conditional on successful fits; the uncertainty from representation and partition selection was not propagated. MFPT and TPT uncertainty intervals have not yet been estimated. The five-state preliminary plots should not be interpreted as the final four-state model. The next step is to apply the pipeline to a peptide or small protein with frequent folding and unfolding transitions.

## Citation

Takeshi Kobayashi, *Markov state modelling of pentapeptide conformational dynamics*, research portfolio, December 2026. This is an independent benchmark analysis, not a peer-reviewed publication. Please also cite the source dataset and relevant MSM methodology.
