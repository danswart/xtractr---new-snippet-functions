library(htmltools)

# Generic video to HTML function
video2html <- function(video_path,
                       width = "70%",
                       height = NULL,
                       autoplay = FALSE,
                       loop = FALSE,
                       muted = FALSE,
                       controls = TRUE,
                       nodownload = TRUE,
                       copy_paste = FALSE,
                       video_type = NULL) {
  
  # Check if file exists
  if (!file.exists(video_path)) {
    stop(paste("Video file not found:", video_path))
  }
  
  # Auto-detect video type if not specified
  if (is.null(video_type)) {
    ext <- tolower(tools::file_ext(video_path))
    video_type <- switch(ext,
                        mp4 = "video/mp4",
                        mov = "video/quicktime",
                        webm = "video/webm",
                        ogg = "video/ogg",
                        ogv = "video/ogg",
                        stop(paste("Unsupported video format:", ext)))
  }
  
  # Video attributes
  attrs <- c(
    if (controls) "controls",
    if (autoplay) "autoplay",
    if (loop) "loop",
    if (muted) "muted",
    if (nodownload) 'controlsList="nodownload"'
  )
  
  # Build style attribute
  style_parts <- c(
    paste0("width:", width),
    if (!is.null(height)) paste0("height:", height)
  )
  style <- paste(style_parts, collapse=";")
  
  # Generate HTML code
  html_code <- paste0(
    '<div style="text-align:center;">',
    '<video ', paste(attrs, collapse=" "), ' style="', style, '">',
    '<source src="', video_path, '" type="', video_type, '">',
    'Your browser does not support the video tag.',
    '</video>',
    '</div>'
  )
  
  if (copy_paste) {
    # Print HTML code for copy-paste
    cat(html_code, "\n")
    invisible(NULL)
  } else {
    # Return HTML for direct rendering in slide
    HTML(html_code)
  }
}

# Usage examples:
# # Auto-detect video type from file extension
# video2html("media/video.mp4")
# video2html("media/video.mov")
# video2html("media/video.webm")
#
# # With custom dimensions
# video2html("media/video.mp4", width="70%", height="360px")
#
# # With video controls
# video2html("media/video.mov", autoplay=TRUE, muted=TRUE, loop=TRUE)
#
# # Print HTML for copy-paste (DO NOT USE IN A REVEALJS SLIDE PRESENTATION, ONLY QUARTO)
# video2html("media/video.mov", width="70%", copy_paste=TRUE)
#
# # Manually specify video type if needed
# video2html("media/video.mp4", video_type="video/mp4")