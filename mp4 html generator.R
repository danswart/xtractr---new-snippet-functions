# create mp4 html code
# the package name 'htmlgeneratoR' is available on CRAN, etc.
# the package name 'htmlhelper' is available on CRAN, etc.

library(htmltools)

mp42html <- function(mp4_path,
                     width = "70%",
                     height = NULL,
                     autoplay = FALSE,
                     loop = FALSE,
                     muted = FALSE,
                     controls = TRUE,
                     nodownload = TRUE,
                     copy_paste = FALSE) {

  # Video attributes
  attrs <- c(
    if (controls) "controls",
    if (autoplay) "autoplay",
    if (loop) "loop",
    if (muted) "muted",
    if (nodownload) 'controlsList="nodownload"'
  )

  style <- paste0("width:", width,
                  if (!is.null(height)) paste0(";height:", height))

  html_code <- paste0(
    '<div style="text-align:center;">',
    '<video ', paste(attrs, collapse=" "), ' style="', style, '">',
    '<source src="', mp4_path, '" type="video/mp4">',
    'Your browser does not support the video tag.',
    '</video>',
    '</div>'
  )

  if (copy_paste) {
    # Print HTML code for copy-paste
    cat(html_code, "\n")
  } else {
    # Return HTML for direct rendering in slide
    HTML(html_code)
  }
}


# Usage

# # Render directly in slide
# mp42html("media/FINAL-dms-6m-1-grows-enuf-1-not.mp4", width="70%", height="360px")
#
# # Or print HTML for copy-paste  DO NOT USE IN A REVEALJS SLIDE PRESENTATION, ONLY QUARTO
# mp42html("media/FINAL-dms-6m-1-grows-enuf-1-not.mp4", width="70%", copy_paste=TRUE)
