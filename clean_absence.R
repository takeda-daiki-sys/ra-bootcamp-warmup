library(tidyverse)
library(readxl)
#-------
# データの読み込み
df_original <- read_rds("/Users/daiki/Documents/東大/教材/3a/RAブートキャンプ/事前課題について/事前課題/01_docs/事前課題1/working directory/data/original/df_original.rds")
list_original <- read_rds("/Users/daiki/Documents/東大/教材/3a/RAブートキャンプ/事前課題について/事前課題/01_docs/事前課題1/working directory/data/original/list_original.rds")

# クリーニング
# dfについて
df_cleaned <- 
  df_original |>
  mutate(
    year = as.numeric(year),
    number_student = as.numeric(number_student)
  )

# listについて
#blank の列を削除、データの型を適切に変換
list_cleaned <-
  list_original |>
  map(\(df){
    df |>
      select(!blank) |>
      mutate(
        number_absence = as.numeric(number_absence),
        prefecture_index = row_number())
  }) 

# パネルデータ化
list_cleaned <-
  list_cleaned |>
  bind_rows(.id = "year") |>
  mutate(year = as.numeric(str_remove(year, "年度")))

# 生徒数データ、不登校数データと接続
list_cleaned <-
  list_cleaned |>
  arrange(prefecture_index, year) |>
  select(!prefecture_index)

df_cleaned <-
  df_cleaned |>
  left_join(list_cleaned, by = c("prefecture", "year"))

# 割合を計算
df_cleaned <-
  df_cleaned |>
  mutate(absence_rate = number_absence / number_student)

# 保存
saveRDS(df_cleaned,"/Users/daiki/Documents/東大/教材/3a/RAブートキャンプ/事前課題について/事前課題/01_docs/事前課題1/working directory/data/cleaned/df_cleaned.rds")


