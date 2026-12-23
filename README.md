# Análisis de Firmas Espectrales: Colima y Tabasco

## Descripción
Este proyecto analiza firmas espectrales capturadas con un dron multiespectral (Mavic 3M) en cultivos de plátano en los estados de Colima y Tabasco. El objetivo es comparar el comportamiento de índices de vegetación (NDVI, GNDVI, NDRE, LCI, OSAVI) entre clases de hojas y estados, como base para un sistema de diagnóstico fitosanitario.

## Datos
- **Fuente:** `firmas_espectrales_maestra.csv` (2150 muestras, 15 variables).
- **Variables clave:** `clase` (11 clases), `estado` (Colima, Tabasco), bandas (`result_gre`, `result_red`, `result_nir`, `result_r_1`) e índices (`ndvi`, `gndvi`, `ndre`, `lci`, `osavi`).

## Metodología
1. **Carga y limpieza:** `read_csv()`, `janitor::clean_names()`, conversión de categóricas a factor.
2. **Análisis:** `group_by()` + `summarise()` para promedios y desviaciones; `pivot_longer()` / `pivot_wider()` para comparaciones.
3. **Visualización:** `ggplot2` para boxplots, densidades y gráficos facetados.

## Estructura del proyecto
- `datos/`: archivo CSV original.
- `scripts/`: scripts de R (`01_analisis_completo.R`).
- `resultados/`: tablas resumen, gráficos y archivos binarios (`rds`, `parquet`).
- `informes/`: reporte en Quarto (si aplica).

## Cómo reproducirlo
1. Clonar el repositorio.
2. Abrir el proyecto en RStudio.
3. Correr `scripts/01_analisis_completo.R`.

## Resultados principales
- El **NDRE** es el índice que mejor separa hoja sana de hoja necrótica.
- La **maleza acuática** presenta un NDVI más alto que la hoja sana en Colima.
- Existen diferencias entre Colima y Tabasco que deben considerarse en futuros modelos.

## Autor
Geog. José Joshua Josimar Silva Cortés  
Maestro en Administración (Gestión Pública)  
Especialista en sensores remotos y drones multiespectrales
