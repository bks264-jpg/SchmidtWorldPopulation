library(tidyverse)
library(rvest)

url <- "https://en.wikipedia.org/wiki/FIFA_World_Cup_records_and_statistics"
page <- read_html(url)
tables <- page %>% html_nodes("table")

Hosts_Raw      <- html_table(tables[[1]], fill = TRUE)
Goals_Raw      <- html_table(tables[[12]], fill = TRUE)
Attendance_Raw <- html_table(tables[[17]], fill = TRUE)

WorldCup_Hosts <- as_tibble(Hosts_Raw, .name_repair = "unique") %>%
  select(Year = 1, Hosts = 2) %>%
  mutate(Year = as.numeric(str_extract(as.character(Year), "\\d{4}"))) %>%
  filter(!is.na(Year)) %>%
  distinct(Year, .keep_all = TRUE)

WorldCup_Goals <- as_tibble(Goals_Raw, .name_repair = "unique") %>%
  select(Year = 1, Goals = 3) %>%
  mutate(
    Year = as.numeric(str_extract(as.character(Year), "\\d{4}")),
    Goals = as.numeric(str_remove_all(str_remove_all(as.character(Goals), "\\[.*?\\]"), "[^0-9]"))
  ) %>%
  filter(!is.na(Year)) %>%
  distinct(Year, .keep_all = TRUE)

WorldCup_Attendance <- as_tibble(Attendance_Raw, .name_repair = "unique") %>%
  select(
    Year = 1,
    Matches = 2,
    Total = 3
  ) %>%
  mutate(
    Year = as.numeric(str_extract(as.character(Year), "\\d{4}")),
    Matches = as.numeric(str_remove_all(str_remove_all(as.character(Matches), "\\[.*?\\]"), "[^0-9]")),
    Total = as.numeric(str_remove_all(str_remove_all(as.character(Total), "\\[.*?\\]"), "[^0-9]"))
  ) %>%
  filter(!is.na(Year)) %>%
  distinct(Year, .keep_all = TRUE)

WorldCup_Attendance <- WorldCup_Attendance %>%
  filter(Year != 2026) %>%
  bind_rows(
    tibble(
      Year = 2026,
      Matches = 104,
      Total = 6810966
    )
  )

World_Cup <- WorldCup_Hosts %>%
  left_join(WorldCup_Goals, by = "Year") %>%
  left_join(WorldCup_Attendance, by = "Year") %>%
  select(Year, Hosts, Matches, Goals, Total) %>%
  filter(Year <= 2026) %>%
  rename(Totalattendance = Total) %>%
  mutate(
    Averageattendance = round(Totalattendance / Matches),
    WorldCup = str_remove_all(paste0(Year, Hosts), "\\s+")
  ) %>%
  select(-Hosts, -Year) %>%
  relocate(WorldCup)

usethis::use_data(World_Cup, overwrite = TRUE)
