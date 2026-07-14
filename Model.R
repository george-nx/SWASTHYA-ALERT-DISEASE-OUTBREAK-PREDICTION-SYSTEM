library(dplyr)
library(caret)
library(randomForest)

df <- read.csv("C:/Users/Hp/Downloads/cleaned_disease_dataset.xls")

df <- na.omit(df)

df_model <- df %>%
  select(-Unique_ID, -Comments, -Outbreak_Start, -Report_Date)

char_cols <- names(df_model)[sapply(df_model, is.character)]

for(col in char_cols){
  df_model[[col]] <- as.numeric(as.factor(df_model[[col]]))
}

df_model$Outbreak <- as.factor(df_model$Outbreak)

set.seed(123)

trainIndex <- createDataPartition(
  df_model$Outbreak,
  p = 0.8,
  list = FALSE
)

train <- df_model[trainIndex, ]
test <- df_model[-trainIndex, ]

rf_model <- randomForest(
  Outbreak ~ .,
  data = train,
  ntree = 200,
  importance = TRUE
)

pred <- predict(rf_model, test)

cm_result <- confusionMatrix(
  pred,
  test$Outbreak
)

print(cm_result)

saveRDS(rf_model, "disease_model.rds")
saveRDS(test, "test_data.rds")
saveRDS(cm_result, "confusion_matrix.rds")
saveRDS(df, "original_data.rds")
