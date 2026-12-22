# ---- Step 9: save results ----
dir.create("outputs", showWarnings = FALSE)

# Check: did the spatial model fix the clustering? (want a number near 0)
moran.test(residuals(m3), lw, zero.policy = TRUE)

# Save the residual map
p_resid <- ggplot(tracts_m) +
  geom_sf(aes(fill = resid), color = NA) +
  scale_fill_gradient2(low = "blue", mid = "white", high = "red") +
  labs(title = "Where the non-spatial model missed (Model 2 residuals)",
       subtitle = "Red = more EVs than predicted, blue = fewer",
       fill = "Residual") +
  theme_minimal()
ggsave("outputs/model2_residuals_map.png", p_resid, width = 8, height = 5, dpi = 200)

# Save the scatter plot
p_scatter <- ggplot(tracts, aes(x = Poverty, y = evs_per_1000)) +
  geom_point(alpha = 0.3) +
  geom_smooth(method = "lm") +
  labs(title = "Poverty vs. EV ownership, WA census tracts",
       x = "Poverty (%)", y = "EVs per 1,000") +
  theme_minimal()
ggsave("outputs/poverty_vs_evs.png", p_scatter, width = 7, height = 5, dpi = 200)

# Comparison table: Model 2 vs. Model 3
terms <- c("Poverty", "pct_renters", "log1p(ports_per_10k)")
comparison <- tibble(
  term = terms,
  model2_ignores_location = coef(m2)[terms],
  model3_spatial = m3$coefficients[terms]
)
write_csv(comparison, "outputs/model_comparison.csv")
comparison

# Save the full spatial model output as text
writeLines(capture.output(summary(m3)), "outputs/model3_summary.txt")# ---- Step 9: save results ----
dir.create("outputs", showWarnings = FALSE)

# Check: did the spatial model fix the clustering? (want a number near 0)
moran.test(residuals(m3), lw, zero.policy = TRUE)

# Save the residual map
p_resid <- ggplot(tracts_m) +
  geom_sf(aes(fill = resid), color = NA) +
  scale_fill_gradient2(low = "blue", mid = "white", high = "red") +
  labs(title = "Where the non-spatial model missed (Model 2 residuals)",
       subtitle = "Red = more EVs than predicted, blue = fewer",
       fill = "Residual") +
  theme_minimal()
ggsave("outputs/model2_residuals_map.png", p_resid, width = 8, height = 5, dpi = 200)

# Save the scatter plot
p_scatter <- ggplot(tracts, aes(x = Poverty, y = evs_per_1000)) +
  geom_point(alpha = 0.3) +
  geom_smooth(method = "lm") +
  labs(title = "Poverty vs. EV ownership, WA census tracts",
       x = "Poverty (%)", y = "EVs per 1,000") +
  theme_minimal()
ggsave("outputs/poverty_vs_evs.png", p_scatter, width = 7, height = 5, dpi = 200)

# Comparison table: Model 2 vs. Model 3
terms <- c("Poverty", "pct_renters", "log1p(ports_per_10k)")
comparison <- tibble(
  term = terms,
  model2_ignores_location = coef(m2)[terms],
  model3_spatial = m3$coefficients[terms]
)
write_csv(comparison, "outputs/model_comparison.csv")
comparison

# Save the full spatial model output as text
writeLines(capture.output(summary(m3)), "outputs/model3_summary.txt")# ---- Step 9: save results ----
dir.create("outputs", showWarnings = FALSE)

# Check: did the spatial model fix the clustering? (want a number near 0)
moran.test(residuals(m3), lw, zero.policy = TRUE)

# Save the residual map
p_resid <- ggplot(tracts_m) +
  geom_sf(aes(fill = resid), color = NA) +
  scale_fill_gradient2(low = "blue", mid = "white", high = "red") +
  labs(title = "Where the non-spatial model missed (Model 2 residuals)",
       subtitle = "Red = more EVs than predicted, blue = fewer",
       fill = "Residual") +
  theme_minimal()
ggsave("outputs/model2_residuals_map.png", p_resid, width = 8, height = 5, dpi = 200)

# Save the scatter plot
p_scatter <- ggplot(tracts, aes(x = Poverty, y = evs_per_1000)) +
  geom_point(alpha = 0.3) +
  geom_smooth(method = "lm") +
  labs(title = "Poverty vs. EV ownership, WA census tracts",
       x = "Poverty (%)", y = "EVs per 1,000") +
  theme_minimal()
ggsave("outputs/poverty_vs_evs.png", p_scatter, width = 7, height = 5, dpi = 200)

# Comparison table: Model 2 vs. Model 3
terms <- c("Poverty", "pct_renters", "log1p(ports_per_10k)")
comparison <- tibble(
  term = terms,
  model2_ignores_location = coef(m2)[terms],
  model3_spatial = m3$coefficients[terms]
)
write_csv(comparison, "outputs/model_comparison.csv")
comparison

# Save the full spatial model output as text
writeLines(capture.output(summary(m3)), "outputs/model3_summary.txt")
