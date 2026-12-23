# ==============================================================================
# PROYECTO: Análisis de Firmas Espectrales Colima-Tabasco
# AUTOR: Geog. José Joshua Josimar Silva Cortés
# OBJETIVO: Análisis exploratorio de firmas espectrales
# ==============================================================================

# --- 0. LIBRERÍAS ---
library(tidyverse)
library(janitor)

# --- 1. CARGA DE DATOS ---
firmas <- read_csv("datos/firmas_espectrales_maestra.csv")

# --- 2. LIMPIEZA ---
firmas_limpias <- firmas |> 
  janitor::clean_names() |> 
  mutate(
    clase = factor(clase),
    estado = factor(estado)
  )

# --- 3. RESUMEN POR ESTADO Y CLASE ---
resumen <- firmas_limpias |> 
  group_by(estado, clase) |> 
  summarise(
    ndvi_mean = mean(ndvi, na.rm = TRUE),
    ndre_mean = mean(ndre, na.rm = TRUE),
    n = n(),
    .groups = "drop"
  )

write_csv(resumen, "resultados/resumen_ndvi.csv")

# --- 4. COMPARACIÓN HOJA SANA VS NECRÓTICA ---
comparacion <- firmas_limpias |> 
  filter(clase %in% c("Hoja sana iluminada", "Hoja necrotica")) |> 
  pivot_longer(
    cols = c(ndvi, gndvi, ndre),
    names_to = "indice",
    values_to = "valor"
  ) |> 
  group_by(clase, indice) |> 
  summarise(promedio = mean(valor, na.rm = TRUE), .groups = "drop") |> 
  pivot_wider(names_from = clase, values_from = promedio)

write_csv(comparacion, "resultados/comparacion_indices.csv")

# --- 5. GRÁFICO: BOXPLOT NDVI ---
grafico <- firmas_limpias |> 
  filter(clase %in% c("Hoja sana iluminada", "Hoja con estres temprano", "Hoja necrotica")) |> 
  ggplot(aes(x = clase, y = ndvi, fill = clase)) +
  geom_boxplot(alpha = 0.7) +
  facet_wrap(~ estado) +
  labs(
    title = "Comparación de NDVI en hojas de plátano",
    x = "Clase", y = "NDVI"
  ) +
  theme_minimal()

ggsave("resultados/grafico_ndvi.png", grafico, width = 10, height = 6, dpi = 300)
