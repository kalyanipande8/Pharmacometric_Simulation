library(ggplot2)
library(dplyr)

# Load Data
data <- read.csv("results/simulation_results.csv")

# Summary Statistics
summary_stats <- data %>%
  group_by(Scenario, Time, Dose, WeightGroup) %>%
  summarise(
    Median_Conc = median(Conc),
    Q5 = quantile(Conc, 0.05),
    Q95 = quantile(Conc, 0.95)
  )

# Plotting
p <- ggplot(summary_stats, aes(x = Time, y = Median_Conc, group = interaction(Dose, WeightGroup), color = as.factor(Dose))) +
  geom_line(size = 1) +
  geom_ribbon(aes(ymin = Q5, ymax = Q95, fill = as.factor(Dose)), alpha = 0.2) +
  facet_wrap(~WeightGroup) +
  labs(
    title = "Projected PK Profiles by Dose and Weight Group",
    subtitle = "Median with 90% Prediction Intervals",
    x = "Time (h)",
    y = "Concentration (mg/L)",
    color = "Dose (mg)",
    fill = "Dose (mg)"
  ) +
  theme_minimal()

# Save Plot
ggsave("results/projection_plot.png", p, width = 10, height = 6)

print("Analysis Complete. Plot saved to results/projection_plot.png")
