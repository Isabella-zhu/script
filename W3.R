if (!require("pacman")) install.packages("pacman")
pacman::p_load(tidyverse, kableExtra, flextable, skimr, here)
setwd("~/Downloads")
data <- read.csv("EMDAT.csv", header = TRUE)
skim(data)
df <- data %>% select(Entity, Year, deaths_all_disasters, injured_all_disasters, 
                      homeless_all_disasters) %>% rename (deaths = deaths_all_disasters, 
                                                          injuries = injured_all_disasters, 
                                                          homelessness = homeless_all_disasters, 
                                                          country = Entity)
glimpse(df)
averages <- df %>% filter(!country %in% c("World", "Soviet Union")) %>% 
  group_by(country) %>% summarise(avg_deaths = mean(deaths, na.rm = TRUE), avg_injuries = mean(injuries, na.rm = TRUE),
                                  avg_homelessness = mean(homelessness, na.rm = TRUE))
top_10_deaths <- averages %>% arrange(desc(avg_deaths)) %>% head(10) %>% 
  kable(caption = "Top 10 Countries by Average Deaths")
top_10_injuries <- averages %>% arrange(desc(avg_injuries)) %>% head(10) %>% 
  kable(caption = "Top 10 Countries by Average Injuries")
top_10_homelessness <- averages %>% arrange(desc(avg_homelessness)) %>% head(10) %>% 
  kable(caption = "Top 10 Countries by Average Homelessness")
df <- df %>% mutate(high_death = ifelse(deaths > 500, 1, 0))
df_wide <- df %>% pivot_wider(names_from = Year, values_from = c(deaths, injuries, 
                                                                 homelessness, 
                                                                 high_death))
saveRDS(df_wide, "df_wide.rds")
system("which git")
getwd()
