#- 00_descargar_datos.R ------------------------------------------------------
#- Trabajo: envejecimiento y gasto en pensiones en Europa (España como caso)
#- Descarga los datos de Eurostat y guarda una copia en datos/ (se ejecuta una sola vez).
#- El trabajo (trabajo.qmd) lee los CSV de datos/, así no depende de que Eurostat funcione.
#- Abrir antes el Rproject (trabajo_BigData.Rproj) para que las rutas relativas funcionen.
#- Datos descargados el 1 de diciembre de 2026.

library(tidyverse)
library(eurostat)


#- 1) Dependencia de mayores y edad mediana (demo_pjanind) ------------------
#- OLDDEP1 = ratio de dependencia de mayores (65+ por cada 100 de 15-64); MEDAGEPOP = edad mediana
demo <- get_eurostat("demo_pjanind", time_format = "num")
demo %>% distinct(indic_de)   #- para ver los indicadores disponibles

demo %>%
  filter(indic_de %in% c("OLDDEP1", "MEDAGEPOP")) %>%
  filter(str_length(geo) == 2 | geo == "EU27_2020") %>%   #- países y UE-27 (quitamos otros agregados)
  select(geo, indicador = indic_de, year = TIME_PERIOD, valor = values) %>%
  write_csv("datos/envejecimiento_dependencia.csv")


#- 2) Ingreso neto equivalente mediano por edad (ilc_di03) -------------------
#- MED_EI = mediana del ingreso equivalente, en euros, ambos sexos; 3 tramos de edad
ingresos <- get_eurostat("ilc_di03", time_format = "num")

ingresos %>%
  filter(statinfo == "MED_EI", unit == "EUR", sex == "T",
         age %in% c("Y18-24", "Y25-49", "Y_GE65")) %>%
  filter(str_length(geo) == 2 | geo == "EU27_2020") %>%
  mutate(pais = label_eurostat(geo, dic = "geo")) %>%
  select(geo, pais, edad = age, year = TIME_PERIOD, ingreso = values) %>%
  write_csv("datos/ingresos_xedad.csv")


#- 3) Gasto en pensiones en % del PIB (spr_exp_pens) -------------------------
#- total de pensiones (spdepb) y de regímenes (spdepm), en % del PIB
pensiones <- get_eurostat("spr_exp_pens", time_format = "num")

pensiones %>%
  filter(spdepb == "TOTAL", spdepm == "TOTAL", unit == "PC_GDP") %>%
  filter(str_length(geo) == 2 | geo == "EU27_2020") %>%
  mutate(pais = label_eurostat(geo, dic = "geo")) %>%
  select(geo, pais, year = TIME_PERIOD, gastopen = values) %>%
  write_csv("datos/gasto_pensiones.csv")
