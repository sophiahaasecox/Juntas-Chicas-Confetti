# Sophia Haase Cox
# created 5/12/23
# last edited 9/25/25

# contains the code for working with the X. eve JUCH wild-caught phenotype data
# Filtering the dataset to make a case-control dataset for GWAS, 
# phenotype scores 3, 4, and 5 (case) vs score 0 (controls), removing phenotype categories 1 and 2 due to ambiguity

# install packages and load libraries
install.packages("tidyverse")
library(tidyverse)
library("dplyr")

getwd()

# load the dataset

phenotype_data <- read.csv("xvar_JUCH23_phenotype_data_paths.csv")

colnames(phenotype_data)

# renaming confetti caudal phenotype column
phenotype_data <- phenotype_data %>% 
  rename("confetti_caudal" = "confetti.caudal..0.5.")

head(phenotype_data)

colnames(phenotype_data)

# making filtered dataframe of just caudal phenotypes 0, 3, 4, 5

phenotype_data_filtered <- phenotype_data %>%
  filter(confetti_caudal == 0 | confetti_caudal == 3 | confetti_caudal== 4 | 
           confetti_caudal == 5)

head(phenotype_data_filtered)

# making new column of case control phenotypes
phenotype_data_filtered_yesno <- phenotype_data_filtered %>%
  mutate(yesno = ifelse(confetti_caudal==0, "no", "yes"))

# making new column of case control phenotypes, replacing no and yes with 0s and 1s 
phenotype_data_filtered_01 <- phenotype_data_filtered_yesno %>%
  mutate(casecontrol = ifelse(yesno == "no", 0, 1))

# write out the new dataset as a txt
write.table(phenotype_data_filtered_01, "filtered_confetti_data_paths.txt", 
            quote=FALSE, sep="\t", row.names=FALSE)
# path to where you want it/name, quote - false, sep = what you want between the entries (tab),
#row names = false