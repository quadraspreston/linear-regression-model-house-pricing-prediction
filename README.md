# House Price Prediction Using Linear Regression

Predicting house prices using linear regression models on an open housing dataset from Kaggle.

## Overview

This project builds and evaluates linear regression models to predict house prices based on property features. The workflow covers data cleaning, exploratory analysis, feature significance testing with ANOVA, and training simple and multiple linear regression models in R.

## Dataset

**Source:** Kaggle – [Housing Price Prediction](https://www.kaggle.com/datasets/harishkumardatalab/housing-price-prediction/data) (`Housing.csv`)

**Format:** CSV with 545 observations and 13 variables

**Variables:**
- `price` – house price (target variable)
- `area` – area in square feet
- `bedrooms` – number of bedrooms
- `bathrooms` – number of bathrooms
- `stories` – number of stories
- `mainroad` – connected to main road (Yes/No)
- `guestroom` – has guest room (Yes/No)
- `basement` – has basement (Yes/No)
- `hotwaterheating` – has hot water heating system (Yes/No)
- `airconditioning` – has air conditioning system (Yes/No)
- `parking` – number of parking spaces
- `prefarea` – located in preferred area (Yes/No)
- `furnishingstatus` – furnishing status (Fully Furnished / Semi-Furnished / Unfurnished)


### Model Comparison

**Model 1: Simple Linear Regression (area only)**
- R-squared: ~0.55 (area explains ~55% of price variance)
- Accuracy: ~71%
- RMSE: Average prediction error in price units

**Model 2: Multiple Linear Regression (all significant factors)**
- R-squared: ~0.79 (factors explain ~79% of price variance)
- Accuracy: ~78.75%
- RMSE: Lower than Model 1 (smaller prediction errors)

### Key Findings

- There is a clear **positive relationship** between house area and price
- Several categorical features (amenities, location factors) **significantly influence** price
- **Model 2 outperforms Model 1** by incorporating significant categorical factors
- The scatter plot shows a general upward trend with some variability around the regression line
- Linear regression captures the main relationship but some variance remains unexplained

## Limitations

- Linear regression assumes a straight-line relationship, which may not capture all nuances
- Some external factors influencing house prices are not available in the dataset
- Categorical factor encoding might benefit from more sophisticated approaches


## Libraries Used

- **dplyr** – Data manipulation and preprocessing
- **ggplot2** – Data visualization
- **foreach** – Efficient iteration for ANOVA calculations
- **tibble** – Cleaner data frame output

## Dataset Credit

The dataset used in this project is `Housing.csv` from the Kaggle [Housing Price Prediction](https://www.kaggle.com/datasets/harishkumardatalab/housing-price-prediction/) dataset.
The dataset is licensed under CC0 (public domain).