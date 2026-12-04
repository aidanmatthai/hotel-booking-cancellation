# Run from the repository root with Rscript build.R, or source("build.R") in RStudio.
data_file <- file.path("data", "hotels.csv")

if (!file.exists(data_file)) {
  dir.create(dirname(data_file), showWarnings = FALSE)
  temporary_file <- tempfile(tmpdir = dirname(data_file))
  download_status <- download.file(
    paste0(
      "https://raw.githubusercontent.com/rfordatascience/tidytuesday/",
      "master/data/2020/2020-02-11/hotels.csv"
    ),
    destfile = temporary_file,
    mode = "wb"
  )

  if (download_status != 0L || !file.rename(temporary_file, data_file)) {
    stop("Could not download hotels.csv.")
  }
}

dir.create("docs", showWarnings = FALSE)
rmarkdown::render(
  "stat796-gradproject-aidan.Rmd",
  output_format = "html_document",
  output_file = "index.html",
  output_dir = "docs"
)
