library(tidyverse)
library(doc2vec)

# voprosy_jazykoznanija ---------------------------------------------------

read_csv("Vestnik_Volgogradskogo_gosudarstvennogo_universiteta.csv") |> 
  filter(!is.na(abstract))  ->
  df

df |>
  rename(text = abstract) |>
  mutate(doc_id = as.character(1:n()),
         text = str_replace_all(text, "\\s", " "))  |> 
  select(doc_id, text)  |> 
  paragraph2vec() ->
  model

library(uwot)
as.matrix(model, which = "docs") |>
  umap(metric = "cosine", init = "pca") |> 
  as_tibble() |> 
  bind_cols(df) |> 
  write_csv("Vestnik_Volgogradskogo_gosudarstvennogo_universiteta_vectorized.csv")

read_csv("Vestnik_Volgogradskogo_gosudarstvennogo_universiteta_vectorized.csv") |>
  ggplot(aes(V1, V2))+
  geom_point()