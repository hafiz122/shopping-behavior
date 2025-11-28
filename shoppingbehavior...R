data <- read.csv("shopping_behavior_updated.csv")
library("ggplot2")

#convert variables to correct types (nominal)
data$Gender <- as.factor(data$Gender)
data$Item.Purchased <- as.factor(data$Item.Purchased)
data$Category <- as.factor(data$Category)
data$Location <- as.factor(data$Location)
data$Color <- as.factor(data$Color)
data$Season <- as.factor(data$Season)
data$Payment.Method <- as.factor(data$Payment.Method)
data$Subscription.Status <- as.factor(data$Subscription.Status)
data$Discount.Applied <- as.factor(data$Discount.Applied)
data$Promo.Code.Used <- as.factor(data$Promo.Code.Used)
data$Shipping.Type <- as.factor(data$Shipping.Type)

#convert variables to correct types (ordinal)
data$Size <- ordered(data$Size, levels = c("Small", "Medium", "Large"))
data$Frequency.of.Purchases <- ordered(data$Frequency.of.Purchases,
                                       levels = c("Annually", "Monthly", "Weekly"))
data$Review.Rating <- ordered(data$Review.Rating, levels = 1:5)

#convert variables to correct types (interval)
data$Age <- as.numeric(data$Age)
data$Purchase.Amount..USD. <- as.numeric(data$Purchase.Amount..USD.)
data$Previous.Purchases <- as.numeric(data$Previous.Purchases)

ggplot(data, aes(x = Age, y = Purchase.Amount..USD., color = Gender)) +
  geom_point(alpha = 0.3, size = 2) +
  geom_smooth(method = "lm", se = FALSE, color = "black") +
  labs(title = "Purchase Amount vs Age by Gender")
