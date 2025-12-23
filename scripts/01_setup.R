# Install necessary packages if not already installed
required_packages <- c("deSolve", "ggplot2", "dplyr", "tidyr", "mass")

new_packages <- required_packages[!(required_packages %in% installed.packages()[,"Package"])]
if(length(new_packages)) install.packages(new_packages)

print("Setup complete. Packages installed.")
