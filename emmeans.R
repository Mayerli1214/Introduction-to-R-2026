library(broom)
library(kableExtra)
library(dplyr)
library(emmeans)
library(car)

sessile <- read.csv("sessile.csv")
head(sessile)


interaction.plot(sessile$Copper, 
                sessile$Orientation,
                sessile$Richness)

# mosel 1 Intraction ------------------------------------------------------
mod1 <- aov(Richness ~ Orientation * Copper, 
            data= sessile)
summary(mod1)

#Assumptions
par(mfrow = c(2, 2))
plot(mod1)

#Normality test
shapiro.test(residuals(mod1))

# Homocedasticity test 
leveneTest(Richness ~ Orientation * Copper, 
           data= sessile)


# Fishing p-value ---------------------------------------------------------


# Log transformation ------------------------------------------------------

sessile$Richness_log <- log(sessile$Richness)
head(sessile)


mod2 <- aov(Richness_log ~ Orientation*Copper, 
            data= sessile)
summary(mod2)

# Assumption --------------------------------------------------------------


# Normality ---------------------------------------------------------------
shapiro.test(residuals(mod2))
leveneTest(Richness_log ~ Orientation*Copper, 
            data= sessile)


# Identify outliers -------------------------------------------------------
rstandard(mod1)

# ind outliers ------------------------------------------------------------

which(rstandard(mod1) > 2)


head(sessile, 14)
sessile2 <- sessile[-c(13),]

mod3 <- aov(Richness ~ Orientation * Copper, 
            data= sessile2)
summary(mod3)

#assumptions 
par(mfrow = c(2, 2))
plot(mod3)

shapiro.test(resid(mod3))
leveneTest(Richness ~Orientation*Copper,
           data= sessile2)

model_count <- glm(events ~ exposure + 
                     group,)
#multiple comparison 
#emmeans
emmeans <- emmeans(mod1, pairwise ~ Copper | Orientation,
        adjust= "tukey")

emmeans::contrast(emmeans, 
                  method= "pairwise") |> 
tidy() |> 
mutate_at(c("estimate", "std.error",
          "statistic", "adj.p.value"),
          round, digits=2) |> 
  kbl()

#  Fishing P-value --------------------------------------------------------


