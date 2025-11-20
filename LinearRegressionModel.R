library(dplyr)
library(ggplot2)
library(foreach)
library(tibble)

#DATA COLLECTION

csv <- "Housing.csv"
data_0 <- read.csv(csv)

#DATA PREPROCESSING

#Duplicate Entries
dupe_entries <- data_0 %>% duplicated() %>% sum()
data_1 <- data_0 %>% distinct()


#Missing Values
print(colSums(is.na(data_1)))
data_2 <- data_1 %>% na.omit()


#Factor Conversion
excluded_cols <- c("price", "area")
data_3 <- data_2 %>%
  mutate(across(
    !all_of(excluded_cols),  
    factor                  
  ))
cat("Converted all columns to factors except:", excluded_cols, "\n")

#DATA VISUALIZATION

ggplot(data_3, aes(x = area, y = price)) +
  geom_point(color = "blue", alpha = 0.6) +
  labs(
    title = "Scatter Plot of Price vs Area",
    x = "Area (sq. ft.)",
    y = "Price"
  ) +
  theme_minimal()

#DATA ANALYSIS

factor_cols <- data_3 %>% select(where(is.factor))
anova_results <- foreach(f = names(factor_cols), .combine = rbind) %do% {
  formula <- as.formula(paste("price ~", f))
  aov_res <- aov(formula, data = data_3)
  p_val <- summary(aov_res)[[1]][["Pr(>F)"]][1]
  means <- tapply(data_3$price, data_3[[f]], mean)
  data.frame(Factor = f,
             Means = paste(names(means), round(means, 0), sep = ":", collapse = "; "),
             p_value = p_val)
}
print(as_tibble(anova_results))

significant_factors <- anova_results %>%
  filter(p_value < 0.05) %>%
  pull(Factor)

data_4 <- data_3 %>%
  select(price, area, all_of(significant_factors))
str(data_4)


#Split Dataset into Train and Test
set.seed(123)
index <- sample(1:nrow(data_4), 0.8 * nrow(data_4))
train <- data_4[index, ]
test  <- data_4[-index, ]

#Models
model_1 <- lm(price ~ area, data = train)
model_2 <- lm(price ~ ., data = train)

#Prediction
predict_1 <- predict(model_1, newdata = test)
predict_2 <- predict(model_2, newdata = test)

#Define functions
accuracy <- function(actual, predicted) {
  mape <- mean(abs((actual - predicted) / actual)) * 100
  acc <- 100 - mape   
  return(acc)
}

rmse <- function(actual, predicted) {
  sqrt(mean((actual - predicted)^2))
}

#Accuracy
acc_1 <- accuracy(test$price,predict_1)
acc_2 <- accuracy(test$price,predict_2)

#RMSE
rmse_1 <- rmse(test$price, predict_1)
rmse_2 <- rmse(test$price, predict_2)


#Results

results <- data.frame(
  Actual = test$price,
  Predicted_Model1 = predict_1,
  Predicted_Model2 = predict_2
)
head(results)

cat("Model 1 R-squared:", summary(model_1)$r.squared, "\n")
cat("Model 1 RMSE:", rmse_1, "\n")
cat("Model 1 Accuracy (%):", acc_1, "\n\n")

cat("Model 2 R-squared:", summary(model_2)$r.squared, "\n")
cat("Model 2 RMSE:", rmse_2, "\n")
cat("Model 2 Accuracy (%):", acc_2, "\n")


