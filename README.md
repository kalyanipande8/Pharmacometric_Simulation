# Pharmacometric Simulation Tool for Drug Development

## Project Overview
This project is a pharmacometric simulation platform designed to support strategic drug development decisions. It utilizes population modeling techniques to simulate over 3,500 scenarios, helping clinical scientists make quantitative projections.

## Structure
- `models/`: Contains the population PK/PD model definitions.
- `scripts/`: R scripts for running simulations and analyzing results.
- `data/`: Input datasets (demographics, dosing regimens).
- `results/`: Output plots and simulation tables.
- `R/`: Helper functions for the simulation platform.

## Features
- **Population Modeling**: Implements quantitative models using R.
- **Scenario Simulation**: Capable of running large-scale simulations (3,500+ scenarios) covering various patient demographics and dosing strategies.
- **Projections**: Generates visual and tabular projections to guide clinical strategy.

## Getting Started
1. Open the project in RStudio or VS Code with the R extension.
2. Run `scripts/01_setup.R` to install necessary packages.
3. Run `scripts/02_run_simulation.R` to execute the simulations.
