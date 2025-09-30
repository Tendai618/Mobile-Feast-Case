# Mobile Feast Analytics Visualization Case - Starter Code
#
# This file provides basic data loading, cleaning, and example visualizations
# to help you get started with the case analysis. Read through all comments
# carefully and run code section by section.

# ================================
# SECTION 1: SETUP AND PACKAGES
# ================================

# Install and load required packages
# If you're new to R: packages are collections of functions that extend R's capabilities
# The tidyverse includes ggplot2 (for visualization) and dplyr (for data manipulation)

if (!require("tidyverse")) {
  install.packages("tidyverse")
  library(tidyverse)
}

if (!require("lubridate")) {
  install.packages("lubridate")
  library(lubridate)
}

if (!require("scales")) {
  install.packages("scales")
  library(scales)
}

# For correlation matrices and advanced visualizations
if (!require("corrplot")) {
  install.packages("corrplot")
  library(corrplot)
}

if (!require("GGally")) {
  install.packages("GGally")
  library(GGally)
}

# Optional: Set a theme for consistent plot appearance
theme_set(theme_minimal())

# ================================
# SECTION 2: DATA CLEANING AND PREPARATION
# ================================

raw <- read_csv("data/mobile_feast_operations.csv")

# HINTS: Data Cleaning and Preparation
# - Inspect your dataset using functions like glimpse(), summary(), and head().
# - Check for missing values and decide how to handle them (e.g., remove or impute).
# - Convert columns to appropriate data types (e.g., dates, factors).
# - Create new variables that may help your analysis (e.g., revenue, categories for weather or price).
# - Consider grouping or summarizing data for city, weekend/weekday, or festival effects.
# - Explore and visualize distributions of key variables before analysis.

# Example: Add a new variable 'quantity_sold' to your dataframe
mobile_feast <- raw |> mutate(revenue = Price * `Quantity Sold`)


# ================================
# SECTION 3: TIME SERIES EXAMPLE
# ================================

# Shows temporal patterns over the year

mobile_feast |>
  ggplot(aes(x = Date, y = `Quantity Sold`)) +
  geom_point(aes(
    color = forcats::fct_rev(forcats::fct(as.character(Festival)))
  )) +
  geom_line(alpha = 0.6, size = 0.5) +
  scale_color_discrete(
    palette = "Set1",
    name = "Food Festival Day",
    labels = c("Yes", "No")
  ) +
  facet_grid(City ~ .) +
  labs(
    title = "Unit Sales by City",
    x = "Date",
    y = "Number of Burgers Sold"
  ) +
  theme_minimal()

# ================================
# SECTION 4: GEOGRAPHIC EXAMPLE
# ================================

# Read municipal data
municipal <- read_csv("data/municipal_demographics.csv")

# Read Southern Ontario Border DataFrame
ontario_border <- read_csv("data/ontario_south_borders.csv")

#ontario_border |> filter(group == 1) |> write_csv("data/ontario_south_borders.csv")

# Read the four municipalities' border data
muni_borders <- read_csv("data/municipalities_borders.csv")

# Plot the Southern Ontario border
ggplot(ontario_border, aes(x = long, y = lat, group = group)) +
  geom_polygon(fill = "lightgrey", color = "black") +
  coord_fixed(1.5) +
  theme_minimal()

# Join municipal data with municipal border data

municipal_map <- muni_borders |>
  left_join(municipal, by = c("csd_code" = "CSD_Code"))

ggplot() +
  # the Ontario border
  geom_polygon(
    data = ontario_border,
    aes(x = long, y = lat, group = group),
    fill = "lightgrey",
    color = "black"
  ) +
  # the municipalities
  geom_polygon(
    data = municipal_map,
    aes(x = long, y = lat, group = group, fill = Population_Density_per_km2),
    color = "black",
    size = 0.3,
    alpha = 0.7
  ) +
  # the centers of the municipalities
  geom_point(
    data = municipal,
    aes(x = Longitude, y = Latitude),
    color = "red",
    size = 3
  ) +
  scale_fill_continuous(name = "Population Density per Km2") +
  labs(
    title = "Southern Ontario and Selected Municipalities",
    x = "Longitude",
    y = "Latitude"
  ) +
  coord_fixed(1.3) +
  theme_void()
