# Análisis de Firmas Esppectrales Colima-Tabasco

## Descripción
Análisis exploratorio de firmas espectrales capturadas con dron multiespectral en cultivos de plátano en Colima y Tabasco. El objetivo es comparar índices de vegetación (NDVI, GNDVI, NDRE) entre clases de hojas y estados.

## Datos
- `datos/firmas_espectrales_maestra.csv`: 2150 muestras espectrales con 15 variables.

## Estructura
- `scripts/`: scripts de análisis en R.
- `resultados/`: tablas resumen y gráficos generados.
- `informes/`: reportes en Quarto.

## Cómo reproducirlo
1. Abrir el proyecto en RStudio.
2. Correr `scripts/01_analisis_completo.R`.

## Resultados principales
- El NDRE es el índice que mejor separa hoja sana de hoja necrótica.
- La maleza acuática tiene NDVI más alto que la hoja sana en Colima.