
library(ggplot2)
library(readxl)
library(dplyr)

data <- read_xlsx("wine_quality.xlsx",
                  sheet="white")
summary(data)
# subset of 200 observation 
data_random <- data |> 
  slice_sample(n=200)

#plot
ggplot(data_random, aes(x=density, y=alcohol)) + 
  geom_point() + 
  geom_smooth(method= lm, se=F)

# Fit
mod <- lm(alcohol ~ density, data= data_random)
summary(mod)

#Assumptions
par(mfrow=c(2,2))
plot(mod)

sum(red)
red <- resid(mod)
shapiro.test(red)


#transform
mod <- lm(log(alcohol) ~ log(density), data = data_random)
shapiro.test(residuals(mod))


mod <- lm (alcohol ~ density,
           data= data_random)

red <-  resid(mod)
hist(red)
shapiro.test(residuals(mod))

# mutipli inear regression 
#fit model
mod <-  lm (alcohol ~ density + pH, data= data_random)
summary(mod)






















































































































































