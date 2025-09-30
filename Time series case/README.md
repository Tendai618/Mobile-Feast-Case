# Mobile Feast Analytics: Visualizing Food Truck Operations

## Important Dates

- **Presentations**: Monday 9/29 (in class)
- **Written Analysis**: Monday 10/6 (4:00 PM)

## Assignment Overview

This case focuses on visualization design using operational data from Emma Patel's food truck _Mediterranean Street_, which operates across four cities in Southern Ontario. You will create static visualizations using ggplot2, making deliberate encoding choices and justifying your design decisions using visualization frameworks from class.

The dataset contains 365 days of operations with 11 variables including location, weather conditions, pricing strategies, festivals, and daily sales outcomes.

## Team Presentation Assignments

### Presenting Teams - 8 minutes + 2 minutes Q&A

- **Team 5**: Question 1 - Spatial Performance Analysis
- **Team 7**: Question 2 - Environmental Demand Drivers
- **Team 8**: Question 3 - Revenue Strategy Optimization

### Non-Presenting Teams

- Attend all presentations and participate in Q&A
- Complete written analysis only (no presentation required)

## Case Questions

_Choose One of the following three questions for Part 1 of Written Analysis. Presenting teams will use their assigned question for their presentation._

### Question 1: Spatial Performance Analysis

Mediterranean Street operates across four Southern Ontario cities with varying market characteristics and geographic constraints. Analyze how location drives performance differences through geographic visualization and spatial pattern analysis. Create map visualizations showing performance distribution across Ontario cities, and explore how geographic factors (city size, market characteristics) influence operational success. Focus on spatial relationships and location-specific insights that could inform expansion or resource allocation decisions.

**Core visualization challenge**: Effective geographic encoding with map projections, spatial pattern identification, location-based comparison techniques.

### Question 2: Environmental Demand Drivers

Food truck operations are heavily influenced by environmental factors including temperature, precipitation, and seasonal conditions. Investigate how weather variables create non-linear demand patterns and interaction effects. Analyze optimal weather conditions, seasonal demand cycles, and weather-based forecasting opportunities. Focus on revealing complex environmental relationships that could inform daily operational planning and inventory management.

**Core visualization challenge**: Non-linear relationship modeling, weather interaction effects, temporal environmental patterns.

### Question 3: Revenue Strategy Optimization

Emma experiments with pricing between $6-$10 per burger across different market contexts. Analyze price elasticity, revenue optimization, and profit maximization strategies. Investigate how pricing sensitivity varies by location, weather, and timing to identify optimal pricing rules for different scenarios. Focus on price-demand relationships and revenue optimization insights that could inform dynamic pricing strategies.

**Core visualization challenge**: Price-demand curve visualization, revenue optimization display, context-dependent elasticity analysis.

_All teams must answer the following two questions in their written analysis._

### Question 4: Municipal Demographic Analysis

Each of the four cities where Mediterranean Street operates represents a distinct demographic and economic market: Hamilton (industrial heritage, diverse population), London (university town, younger demographics), Waterloo (tech hub, highly educated), and Toronto (metropolitan diversity, high density). Analyze how municipal characteristics create different market contexts for food truck operations. Use the provided demographic data to create comprehensive visualizations comparing population density, income levels, education, diversity, and other municipal indicators. Focus on demographic visualization techniques that reveal market differences and potential correlations with food truck performance patterns.

**Core visualization challenge**: Comparative demographic analysis, municipal profiling, market segmentation visualization, demographic correlation analysis.

### Question 5: Temporal Pattern Analysis

Food truck operations follow temporal rhythms across daily, weekly, and seasonal cycles. The dataset provides one year of daily operations data that reveals patterns across different time scales: day-of-week effects (Monday through Sunday performance), seasonal trends (winter through summer operations), and special event timing (festival days). Analyze how sales performance varies across these temporal dimensions using time-series visualization, calendar displays, and cyclical pattern analysis. Focus on revealing temporal insights about optimal operating schedules, seasonal preparation, and weekly planning strategies.

**Core visualization challenge**: Time-series visualization, calendar heatmaps, seasonal trend analysis, weekly cycle display, cyclical pattern recognition.

## Written Analysis Requirements

### All Teams Must Submit:

#### Part 1: Deep Analysis of One Question

- **Presenting teams**: Analyze your assigned question (1, 2, or 3)
- **Non-presenting teams**: Choose ANY question from 1, 2, or 3
- Create 2-3 polished visualizations with design iterations
- Apply Munzner's What/Why/How framework explicitly
- Reference Yau's audience considerations and Tufte's design principles

#### Part 2: Analysis of BOTH Required Questions

- Complete analysis of Question 4 (Multivariate Performance)
- Complete analysis of Question 5 (Operational Intelligence)
- Demonstrate advanced visualization techniques
- Show multivariate and business intelligence capabilities

#### Part 3: Reflection on Visualization Design (500-750 words)

- Framework application insights and lessons learned
- Technical challenges and solutions
- Key takeaways about visualization effectiveness

## Technical Requirements & Tools

**Required**: R, RStudio, ggplot2, tidyverse, maps/mapdata (for geographic analysis), Quarto

**Visualization Types**: Geographic maps, time series, correlation matrices, parallel coordinates, heatmaps, scatterplot matrices, business dashboards

**Code Standards**: Extensive commenting, meaningful variable names, reproducible analysis, proper handling of missing values, accessibility-conscious color choices

## Evaluation Criteria

| Component                    | Weight | Focus                                                                                                  |
| ---------------------------- | ------ | ------------------------------------------------------------------------------------------------------ |
| **Visualization Design**     | 50%    | Encoding choices, visual hierarchy, professional appearance, geographic/multivariate technique mastery |
| **Technical Implementation** | 30%    | Clean code, appropriate transformations, effective use of ggplot2 and mapping packages                 |
| **Framework Application**    | 15%    | Explicit use of Munzner, Yau, and Tufte principles with clear justifications                           |
| **Communication**            | 5%     | Clear explanations, logical flow, actionable insights                                                  |

## Visualization Framework Application

### Munzner's What/Why/How Taxonomy

- **What**: Systematically describe your data abstraction (items, attributes, types)
- **Why**: Clearly articulate user tasks (compare, identify, browse, locate)
- **How**: Justify encoding choices using effectiveness principles

### Yau's Audience Considerations

- **Business Context**: Emma needs operational insights, not academic analysis
- **Cognitive Load**: Balance sophistication with clarity for decision-making
- **Actionable Focus**: Visualizations should suggest specific operational actions

### Tufte's Design Principles

- **Data-Ink Ratio**: Maximize proportion devoted to displaying data
- **Small Multiples**: Use repetition for effective comparison
- **Integration**: Combine text and graphics meaningfully
- **Eliminate Chartjunk**: Remove unnecessary visual elements

## Starter Files Provided

1. **`mobile_feast_starter_code.R`** - Data loading, cleaning, and visualization examples with geographic mapping setup
2. **`case_analysis_template.qmd`** - Structured Quarto template for written analysis
3. **`presentation_template.qmd`** - RevealJS template for presentations (presenting teams only)
4. **`mobile_feast_operations.csv`** - Complete dataset (365 daily observations, 11 variables)

## Common Technical Challenges

**Geographic Visualization**: Use provided Ontario cities coordinates, apply `coord_fixed()` for proper map aspect ratios, integrate spatial and non-spatial variables effectively

**Overplotting**: 365 daily observations require transparency, jittering, faceting, or sampling strategies

**Multivariate Display**: Use correlation matrices, parallel coordinates, or coordinated multiple views rather than cramming everything into single plots

**Color Accessibility**: Apply ColorBrewer palettes, avoid red-green combinations, provide alternative encodings for critical distinctions

**Temporal Patterns**: Handle seasonal trends, day-of-week effects, and weather relationships with appropriate smoothing and grouping

## Submission Instructions

### Presenting Teams

- 8-minute presentation focusing on design iteration and framework application
- 2 minutes for questions and discussion
- Emphasize visualization design rationale over business recommendations

### All Teams

- Submit `case_analysis.qmd` and rendered HTML file via course management system
- Ensure reproducibility with original dataset
- Include all code within Quarto document
- Zip complete project folder for upload

## Academic Integrity & AI Use

Teams may discuss approaches but must create unique visualizations and analyses. Cite external resources and inspiration. Use of AI tools must be disclosed with specific prompts and outputs shared. Code should be original team work.
