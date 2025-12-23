# One-Compartment PK Model Function
# CL: Clearance (L/h)
# V: Volume of distribution (L)
# ka: Absorption rate constant (1/h)
# dose: Dose amount (mg)
# time: Time points to simulate (h)

pk_model_1cmt <- function(time, dose, CL, V, ka) {
  # Elimination rate constant
  k <- CL / V
  
  # Concentration calculation for 1-cmt extravascular dosing
  # C(t) = (Dose * ka / (V * (ka - k))) * (exp(-k * t) - exp(-ka * t))
  
  conc <- (dose * ka / (V * (ka - k))) * (exp(-k * time) - exp(-ka * time))
  return(pmax(conc, 0)) # Ensure no negative concentrations
}
