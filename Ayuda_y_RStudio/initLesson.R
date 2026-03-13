
# ==============================================================================
# 1. VALIDACIÓN
# ==============================================================================
# Verificamos si 'sf' existe antes de intentar cargarlo o usar sus funciones
if (!requireNamespace("sf", quietly = TRUE)) {
  message("¡Ups! Parece que no tienes instalado el paquete 'sf'.")
  message("Este paquete es indispensable para esta lección geoespacial.")
  message("Por favor: ")
  message("  1. Escribe bye() para salir de swirl.")
  message("  2. Ejecuta en la consola: install.packages('sf')")
  message("  3. Una vez instalado, reinicia swirl().")
  stop("Paquete faltante: sf")
}

# ==============================================================================
# 2. CARGA DE HERRAMIENTAS
# ==============================================================================
# Si el paquete existe, lo cargamos
suppressPackageStartupMessages(library(sf))

# ==============================================================================
# 3. PREPARACIÓN DE DATOS (Objeto POI)
# ==============================================================================
# Creamos el Punto de Interés (CDMX) para que el alumno lo vea en el Environment
POI <- st_as_sf(data.frame(
  lugar = "El Zócalo, CDMX",
  x = -99.1332,
  y = 19.4326
), coords = c("x", "y"), crs = 4326)

# ==============================================================================
# 4. LIMPIEZA
# ==============================================================================
# Borramos cualquier residuo y dejamos solo el objeto POI para el alumno
rm(list=ls()[ls() != "POI"])

# Mensaje de éxito opcional para confirmar que todo cargó bien
message("### Entorno geoespacial listo. ¡A darle! ¡Mucho éxito! 🚀 ###")