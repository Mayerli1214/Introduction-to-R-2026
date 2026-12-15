library(readxl)
library(ggplot2)
library(ggrepel)
library(ppcor) # pcor()
library(ggcorrplot) #ggcorrplot()
library(dplyr)

data <- read.csv("nobel_Chocolate.csv")
head(data)

names(data)

# plot --------------------------------------------------------------------

ggplot(data,
       aes(x=chocolate_consumption_kg_year_capita, 
           y=number_of_Nobel_laureates_up_to_the_year_2018)) +
  geom_point() +
  geom_smooth(method=lm, se=F) +
  geom_text_repel(aes(label=country)) + 
  theme_bw()


# Assumption --------------------------------------------------------------



# Normality Test ----------------------------------------------------------


shapiro.test(data$chocolate_consumption_kg_year_capita)
shapiro.test(data$number_of_Nobel_laureates_up_to_the_year_2018)


# correlation -------------------------------------------------------------

cor.test(data$chocolate_consumption_kg_year_capita,
         data$number_of_Nobel_laureates_up_to_the_year_2018,
         method= "spearman",
         exact= FALSE)

# Partial correlation -----------------------------------------------------

partial <- read_xlsx("ACSA_foliar_chemistry.xlsx")
head(partial)
summary(partial)

partial_na <- na.omit(partial)
summary(partial_na)

parcor <- pcor(na.omit(as.data.frame(dplyr::select(partial_na,
               where(is.numeric())

parcor


# plot --------------------------------------------------------------------
partial_na <- na.omit(partial)
corr <- round(cor(partial_na), 3)

ggcorrplot(corr, hc.order=T,
           lab=T)

ggcorrplot(corr, hc.order=T,
           lab=T, type="lower")

ggcorrplot(corr, hc.order=T,
           lab=T, type="upper")
