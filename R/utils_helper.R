#' Load a shapefile from either dev or installed path
#'
#' @param filename Name of the .shp file (with extension)
#' @param subdir Optional subdirectory inside data-raw/ or inst/extdata/
#' @param package Name of the package (defaults to current)
#'
#' @return An sf object
#' @export
load_json_ <- function(filename="quartiers.json", subdir = "m3data", package = utils::packageName()) {
  # Construct relative path
  dev_path <- file.path("data-raw", subdir, filename)

  if (file.exists(dev_path)) {
    return(sf::read_sf(dev_path))
  }

  # Fallback to installed path
  inst_path <- system.file("extdata", subdir, filename, package = package)
  if (inst_path != "") {
    return(sf::read_sf(inst_path))
  }

  stop("Shapefile not found in either data-raw/ or inst/extdata/")
}

