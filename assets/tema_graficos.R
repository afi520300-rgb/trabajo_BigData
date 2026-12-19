# tema_graficos.R: mismo aspecto para todos los gráficos de ggplot2.
# Uso: añadir UNA línea al chunk "datos" de trabajo.qmd, después de library(ggplot2):
#   source("assets/tema_graficos.R")
# Con eso, todos los gráficos usan este tema sin tocar su código.
# Los colores fijados dentro de cada gráfico (scale_fill_manual...) siguen mandando;
# la paleta de abajo es la que usan las capas sin color propio.

library(ggplot2)

paleta <- c(marino = "#1f3a5f", naranja = "#e67e22", verde = "#2e8b57", gris = "#6b7785")

theme_set(
  theme_minimal(base_size = 12, base_family = "sans") +
    theme(
      plot.title        = element_text(face = "bold", colour = paleta[["marino"]]),
      plot.caption      = element_text(colour = paleta[["gris"]], size = 9, hjust = 0),
      axis.title        = element_text(colour = paleta[["gris"]]),
      axis.text         = element_text(colour = "#26303b"),
      panel.grid.minor  = element_blank(),
      panel.grid.major.y = element_blank(),            # en barras horizontales sobran las líneas
      panel.grid.major.x = element_line(colour = "#e3e6ea"),
      plot.margin       = margin(10, 14, 10, 10)
    )
)

update_geom_defaults("col",   list(fill   = paleta[["marino"]]))
update_geom_defaults("point", list(colour = paleta[["marino"]]))
