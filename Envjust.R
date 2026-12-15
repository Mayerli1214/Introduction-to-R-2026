library(ggplot2)
# practice cancer risk ----------------------------------------------------
env_just <- read.csv("Environmental Justice.csv")
head(env_just)

summary(env_just)


install.packages("patchwork")
library(patchwork)
# Cancer risk by Income ---------------------------------------------------

a <- ggplot(env_just, aes(Income_class, Cancer_risk_mil)) +
  geom_boxplot()

# Anova model -------------------------------------------------------------


mod1 <- aov(Cancer_risk_mil ~ Income_class,
            data= env_just)
summary(mod1)

# Check Assumptions for mod1 ----------------------------------------------
par(mfrow= c(2,2))
plot(mod1)

shapiro.test(residuals(mod1))
bartlett.test(Cancer_risk_mil ~ Income_class,
              data= env_just)

# Cancer risk by Ethnicity ------------------------------------------------

b <- ggplot(env_just, aes(Ethnicity, Cancer_risk_mil)) +
  geom_boxplot()

(a+b)
 
mod2 <- aov(Cancer_risk_mil ~ Ethnicity,
            data= env_just)

summary(mod2)

par(mfrow= c(2,2))
plot(mod2)

shapiro.test(residuals(mod2))
bartlett.test(Cancer_risk_mil ~ Ethnicity,
              data= env_just)

summary.lm(mod2)$r.squared
53425 / (53425 + 406814)

# Post hoc Test to ident diffen among groups
TukeyHSD(mod2)
plot(TukeyHSD(mod2))
