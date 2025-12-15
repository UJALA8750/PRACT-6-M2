# Load dataset
df <- read.csv("C:/Users/IT-30/Downloads/DATASETS/retail_sales_dataset.csv",
               stringsAsFactors = FALSE)

# Convert numeric columns
df$Quantity <- as.numeric(df$Quantity)
df$Price.per.Unit <- as.numeric(df$Price.per.Unit)
df$Total.Amount <- as.numeric(df$Total.Amount)

# Remove rows with NA
df_clean <- df[!is.na(df$Quantity) & !is.na(df$Price.per.Unit) & !is.na(df$Total.Amount), ]

# Create expected amount (Quantity * Price per Unit)
df_clean$Expected.Amount <- df_clean$Quantity * df_clean$Price.per.Unit

# Paired t-test: compare Expected Amount vs Total Amount
paired_test <- t.test(df_clean$Expected.Amount, df_clean$Total.Amount, paired = TRUE)

# Print results
print("Paired t-Test: Expected Amount vs Total Amount")
print(paired_test)

