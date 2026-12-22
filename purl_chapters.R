# Pre-render step: write each chapter's R code to code/<chapter>.R, so readers
# can download and run a chapter's code as one script in RStudio.
#  - the shared setup in _common.R is pasted in, so each script stands alone;
#  - chunks marked eval: false (e.g. live database queries) appear commented out
#    with "## "; uncomment them to run;
#  - non-R chunks (Mermaid diagrams) are left out.
dir.create("code", showWarnings = FALSE)
common <- readLines("_common.R")
for (f in list.files(pattern = "^[0-9]{2}-.*\\.qmd$")) {
  out <- file.path("code", sub("\\.qmd$", ".R", f))
  suppressMessages(knitr::purl(f, output = out, documentation = 1, quiet = TRUE))
  x <- readLines(out)
  # drop commented-out Mermaid chunks (lines starting "## %%|" up to the next chunk separator)
  sep  <- grep("^## -{10,}", x)
  merm <- grep("^## %%\\|", x)
  drop <- unlist(lapply(merm[!duplicated(findInterval(merm, sep))], function(i) {
    nxt <- sep[sep > i]; i:(if (length(nxt)) nxt[1] - 1 else length(x))
  }))
  if (length(drop)) x <- x[-drop]
  # paste in the shared setup
  i <- grep('^source\\("_common.R"\\)', x)
  if (length(i)) x <- append(x[-i], common, after = i - 1)
  # keep the script only if the chapter has code beyond the shared setup
  code_lines <- setdiff(trimws(grep("^[^#]", x, value = TRUE)), trimws(common))
  code_lines <- code_lines[code_lines != "" & !grepl("^(suppressPackageStartupMessages|library|\\}\\))", code_lines)]
  if (length(code_lines) == 0) { unlink(out); next }
  header <- c(paste0("# R code for chapter: ", f),
              "# From '(Mostly) Clinical Epidemiology with R' (J.M. Brophy).",
              "# Run from the book's folder so that data/ is found.",
              "# Lines starting with '## ' are not run by default (e.g. live database queries).",
              "")
  writeLines(c(header, x), out)
}

# One zip for readers, code/clinical_epi_files.zip, with everything the scripts need:
# the scripts (code/), the data files (data/), the images used in the chapters (images/)
# and an RStudio project file, so that data/ is found as soon as the project is open.
zip_dir <- file.path(tempdir(), "clinical_epi_files")
unlink(zip_dir, recursive = TRUE)
dir.create(file.path(zip_dir, "code"), recursive = TRUE)
file.copy(list.files("code", pattern = "\\.R$", full.names = TRUE), file.path(zip_dir, "code"))
file.copy("data", zip_dir, recursive = TRUE)
qmd  <- unlist(lapply(list.files(pattern = "\\.qmd$"), readLines, warn = FALSE))
imgs <- list.files("images", recursive = TRUE, full.names = TRUE)
imgs <- imgs[vapply(imgs, function(i) any(grepl(i, qmd, fixed = TRUE)), logical(1))]
imgs <- c(imgs, list.files("images", pattern = "LICENSE", full.names = TRUE))   # licence notices
for (i in imgs) {
  dir.create(file.path(zip_dir, dirname(i)), recursive = TRUE, showWarnings = FALSE)
  file.copy(i, file.path(zip_dir, i))
}
writeLines(c("Version: 1.0", "", "RestoreWorkspace: No", "SaveWorkspace: No"),
           file.path(zip_dir, "clinical_epi.Rproj"))
zip_file <- file.path(normalizePath("code"), "clinical_epi_files.zip")
unlink(zip_file)
old_wd <- setwd(tempdir())
utils::zip(zip_file, "clinical_epi_files", flags = "-r9Xq")
setwd(old_wd)
