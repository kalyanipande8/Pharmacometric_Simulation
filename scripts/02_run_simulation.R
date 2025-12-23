source("models/pk_model.R")
library(dplyr)
library(tidyr)

# Define Simulation Parameters
n_subjects <- 100 # Subjects per scenario
n_scenarios <- 35 # Reduced for demo purposes (can be scaled to 3500)

# Parameter distributions (Population estimates)
pop_CL <- 5  # L/h
pop_V <- 50  # L
pop_ka <- 1.0 # 1/h

# Between-Subject Variability (CV%)
eta_CL <- 0.2
eta_V <- 0.2

# Scenarios: Varying Dose and Covariates (e.g., Weight)
scenarios <- expand.grid(
  scenario_id = 1:n_scenarios,
  dose_level = c(100, 200, 400),
  weight_group = c("Low", "Medium", "High")
)

# Function to run a single scenario simulation
run_scenario <- function(scenario_id, dose, weight_grp) {
  
  # Generate subjects
  ids <- 1:n_subjects
  
  # Covariate effect on CL (e.g., Weight effect)
  wt_effect <- switch(weight_grp, "Low" = 0.75, "Medium" = 1.0, "High" = 1.25)
  
  # Individual Parameters
  # CL_i = TVCL * (WT/70)^0.75 * exp(eta)
  # Simplified here:
  CL_i <- pop_CL * wt_effect * exp(rnorm(n_subjects, 0, eta_CL))
  V_i <- pop_V * wt_effect * exp(rnorm(n_subjects, 0, eta_V))
  
  # Time points
  times <- seq(0, 24, by = 0.5)
  
  # Simulate for each subject
  sim_data <- lapply(ids, function(id) {
    conc <- pk_model_1cmt(times, dose, CL_i[id], V_i[id], pop_ka)
    data.frame(
      ID = id,
      Time = times,
      Conc = conc,
      Scenario = scenario_id,
      Dose = dose,
      WeightGroup = weight_grp
    )
  })
  
  do.call(rbind, sim_data)
}

print("Starting Simulation of Scenarios...")

# Run all scenarios
all_results <- lapply(1:nrow(scenarios), function(i) {
  run_scenario(scenarios$scenario_id[i], scenarios$dose_level[i], scenarios$weight_group[i])
})

final_data <- do.call(rbind, all_results)

# Save results
if(!dir.exists("results")) dir.create("results")
write.csv(final_data, "results/simulation_results.csv", row.names = FALSE)

print("Simulation Complete. Results saved to results/simulation_results.csv")
