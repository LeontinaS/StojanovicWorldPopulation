library(readxl)
library(tidyverse)
library(rvest)


world_cup_tables <- read_html(
  "https://en.wikipedia.org/wiki/FIFA_World_Cup_records_and_statistics") %>%
  html_nodes("table")

length(world_cup_tables)


attendence_table <- html_table(world_cup_tables[[17]]) %>%
  select(1:3) %>%
  filter(Year != "Year")


tournament_table <- html_table(world_cup_tables[[1]]) %>%
  rename(Hosts=Host) %>%
  select(Year, Hosts)


head(attendence_table)
head(tournament_table)



goals_table <- html_table(world_cup_tables[[12]]) %>%
  select(Year, Matches, Goals) %>%
  distinct() %>%
  mutate(Goals=as.numeric(gsub("[^0-9]", "", Goals)))

head(goals_table)


attendence_table <- attendence_table %>%
  filter(Attendance != "TBA") %>%
  rename(Totalattendance=Attendance) %>%
  mutate(Year=as.numeric(Year),
         Totalattendance=as.numeric(gsub("[^0-9]", "", Totalattendance)))%>%
  filter(!is.na(Totalattendance)) %>%
  mutate(Matches=as.numeric(Matches),
         Averageattendance=Totalattendance/Matches) %>%
  select(Year, Totalattendance, Averageattendance)


head(attendence_table)


World_Cup <- tournament_table %>%
  left_join(goals_table, by="Year") %>%
  left_join(attendence_table, by="Year") %>%
  select(Year, Hosts, Matches, Goals, Totalattendance, Averageattendance) %>%
  filter(Year <= 2026)

str(World_Cup)


usethis::use_data(World_Cup, overwrite = TRUE)
