library(tidyverse)
library(readxl)
#-------
# データの読み込み
df_raw <- read_xlsx("/Users/daiki/Documents/東大/教材/3a/RAブートキャンプ/事前課題について/事前課題/01_docs/事前課題1/working directory/data/raw/生徒数/生徒数.xlsx")

file_path_absence <- list.files("/Users/daiki/Documents/東大/教材/3a/RAブートキャンプ/事前課題について/事前課題/01_docs/事前課題1/working directory/data/raw/不登校生徒数", full.names = T)
file_path_absence_year <- 
  list.files("/Users/daiki/Documents/東大/教材/3a/RAブートキャンプ/事前課題について/事前課題/01_docs/事前課題1/working directory/data/raw/不登校生徒数", full.names = F) |>
  str_remove("_不登校生徒数.xlsx") |>
  str_remove("/Users/daiki/Documents/東大/教材/3a/RAブートキャンプ/事前課題について/事前課題/01_docs/事前課題1/working directory/data/raw/不登校生徒数/")
  
list_raw <- 
  map(file_path_absence, \(path){
      read_xlsx(path)
      }) |>
  set_names(file_path_absence_year)

# 変数名の変換
df_original <-
  df_raw |>
  rename(prefecture = "都道府県",
         year = "年度",
         number_student = "生徒数")

list_original <-
  list_raw |>
  map(\(df){
    df |>
      rename(prefecture = "都道府県",
             number_absence= "不登校生徒数")
  }) 

# 保存
saveRDS(df_original, "/Users/daiki/Documents/東大/教材/3a/RAブートキャンプ/事前課題について/事前課題/01_docs/事前課題1/working directory/data/original/df_original.rds")
saveRDS(list_original, "/Users/daiki/Documents/東大/教材/3a/RAブートキャンプ/事前課題について/事前課題/01_docs/事前課題1/working directory/data/original/list_original.rds")
