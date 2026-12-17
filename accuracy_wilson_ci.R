##Calculating CI for Accuracy in confusion matrix calculations. 
install.packages("DescTools")
library(DescTools)

# Example: accuracy from confusion matrix
# Suppose TP=90, FP=10, TN=80, FN=20
# Accuracy = (TP+TN) / (TP+FP+TN+FN)
x <- 10   # correct predictions
n <- 19   # total predictions

# 95% Wilson score CI for accuracy
wilson_ci <- BinomCI(x, n, conf.level = 0.95, method = "wilson")
wilson_ci
