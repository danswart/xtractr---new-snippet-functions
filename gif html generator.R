# GIF html code generator
# the package name 'htmlgeneratoR' is available on CRAN, etc.

gif2html <- function(gif_path,
                     width = "50%",
                     height = NULL,
                     alt = "animated GIF",
                     copy_paste = FALSE) {

  style <- paste0("width:", width,
                  if (!is.null(height)) paste0(";height:", height))

  html_code <- paste0(
    '<div style="text-align:center;">',
    '<img src="', gif_path, '" alt="', alt, '" style="', style, ';">',
    '</div>'
  )

  if (copy_paste) {
    cat(html_code, "\n")
  } else {
    HTML(html_code)
  }
}


# Usage

# # Render GIF in slide
# gif2html("media/chicken-loves-boy.gif", width="50%")
#
# # Or print HTML for copy-paste DO NOT USE IN REVEALJS SLIDES, ONLY QUARTO DOC
# gif2html("media/chicken-loves-boy.gif", width="50%", copy_paste=TRUE)
#


