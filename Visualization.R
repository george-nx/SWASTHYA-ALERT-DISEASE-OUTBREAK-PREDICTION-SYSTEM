library(ggplot2)
library(dplyr)
library(randomForest)
library(pROC)

rf_model <- readRDS("disease_model.rds")
test <- readRDS("test_data.rds")
cm_result <- readRDS("confusion_matrix.rds")
df_original <- readRDS("original_data.rds")

# 1. Feature Importance
varImpPlot(rf_model)

imp <- importance(rf_model)

imp_df <- data.frame(
  Feature = rownames(imp),
  Importance = imp[, "MeanDecreaseGini"]
)

ggplot(imp_df,
       aes(x = reorder(Feature, Importance),
           y = Importance)) +
  geom_col() +
  coord_flip() +
  labs(title = "Feature Importance")

# 2. Confusion Matrix for 3 Classes
cm_table <- as.data.frame(cm_result$table)

ggplot(cm_table,
       aes(x = Reference,
           y = Prediction,
           fill = Freq)) +
  geom_tile() +
  geom_text(aes(label = Freq), size = 5) +
  labs(
    title = "Confusion Matrix",
    x = "Actual Class",
    y = "Predicted Class"
  )

# 3. Outbreak Distribution
ggplot(df_original,
       aes(x = factor(Outbreak))) +
  geom_bar() +
  labs(title = "Outbreak Distribution",
       x = "Outbreak Class",
       y = "Count")

# 4. Cases Distribution
ggplot(df_original,
       aes(x = Cases)) +
  geom_histogram(bins = 30) +
  labs(title = "Cases Distribution",
       x = "Cases",
       y = "Frequency")

# 5. Deaths Distribution
ggplot(df_original,
       aes(x = Deaths)) +
  geom_histogram(bins = 30) +
  labs(title = "Deaths Distribution",
       x = "Deaths",
       y = "Frequency")

# 6. Top 10 Diseases
top_disease <- df_original %>%
  group_by(Disease) %>%
  summarise(Total_Cases = sum(Cases, na.rm = TRUE),
            .groups = "drop") %>%
  arrange(desc(Total_Cases)) %>%
  head(10)

ggplot(top_disease,
       aes(x = reorder(Disease, Total_Cases),
           y = Total_Cases)) +
  geom_col() +
  coord_flip() +
  labs(title = "Top 10 Diseases by Cases",
       x = "Disease",
       y = "Total Cases")

# 7. Top 10 States
top_state <- df_original %>%
  group_by(State) %>%
  summarise(Total_Cases = sum(Cases, na.rm = TRUE),
            .groups = "drop") %>%
  arrange(desc(Total_Cases)) %>%
  head(10)

ggplot(top_state,
       aes(x = reorder(State, Total_Cases),
           y = Total_Cases)) +
  geom_col() +
  coord_flip() +
  labs(title = "Top 10 States by Cases",
       x = "State",
       y = "Total Cases")

# 8. Monthly Disease Trend
monthly_cases <- df_original %>%
  group_by(Year, Month) %>%
  summarise(Total_Cases = sum(Cases, na.rm = TRUE),
            .groups = "drop")

ggplot(monthly_cases,
       aes(x = Month,
           y = Total_Cases,
           group = Year)) +
  geom_line() +
  geom_point() +
  labs(title = "Monthly Disease Trend",
       x = "Month",
       y = "Total Cases")

# 9. Correlation Heatmap
numeric_df <- test %>%
  select(where(is.numeric))

corr_matrix <- cor(numeric_df, use = "complete.obs")

heatmap(corr_matrix,
        main = "Correlation Heatmap")

# 10. ROC / AUC
prob <- predict(rf_model, test, type = "prob")

roc_result <- multiclass.roc(
  test$Outbreak,
  prob
)

print(roc_result)
