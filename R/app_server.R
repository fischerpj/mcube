#' The application server-side
#'
#' @param input,output,session Internal parameters for {shiny}.
#'     DO NOT REMOVE.
#' @import shiny
#' @noRd

app_server <- function(input, output, session) {
  output$map <- renderLeaflet({
    parcelles <- load_shp_("parcelle_Layer.shp", subdir = "m3shp")
    sections <- load_shp_("sect_cad_Layer.shp", subdir = "m3shp")
    secteurs <- load_shp_("label_sec_Layer.shp", subdir = "m3shp")

    # Transform to WGS84 if needed
    if (sf::st_crs(parcelles)$epsg != 4326) {
      parcelles <- sf::st_transform(parcelles, 4326)
    }

    if (sf::st_crs(sections)$epsg != 4326) {
      sections <- sf::st_transform(sections, 4326)
    }

    leaflet(sections) |>
      addTiles() |>
      addPolygons(color = "blue", weight = 1, fillColor = "lightgray", fillOpacity = 0.3,
##                  label = ~glue::glue("{Ident} à {Surface} m2"),
##                  popup = ~as.character(row.names(parcelles)))
    label = ~glue::glue("{Nom}"))
  })
}

#app_server <- function(input, output, session) {
  # Your application server logic
#}
