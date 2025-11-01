# ============================================================================
# File: R/html4video.R
# ============================================================================

#' Embed Video Files in HTML Documents
#'
#' Converts video files (MP4, MOV, WebM, Ogg, AVI, M4V) into HTML5 video elements
#' for embedding in Quarto documents, R Markdown, or other HTML outputs.
#'
#' @param file_path Character string. Path to the video file.
#' @param width Character string. Width of the video (default "70%").
#' @param height Character string or NULL. Height of the video (default NULL).
#' @param autoplay Logical. Should the video start playing automatically? (default FALSE)
#' @param loop Logical. Should the video loop continuously? (default FALSE)
#' @param muted Logical. Should the video be muted? (default FALSE)
#' @param controls Logical. Should video controls be displayed? (default TRUE)
#' @param nodownload Logical. Should the download option be hidden? (default TRUE)
#' @param id Character string or NULL. HTML id attribute for the element.
#' @param class Character string or NULL. HTML class attribute for styling.
#' @param style Character string or NULL. Additional inline CSS styles.
#' @param align Character string. Alignment: "center" (default), "left", "right".
#' @param copy_paste Logical. If TRUE, prints raw HTML code to console.
#'
#' @return HTML object for embedding, or NULL if copy_paste=TRUE.
#' @export
#' @examples
#' \dontrun{
#' # Basic usage
#' html4video("media/demo.mp4")
#'
#' # Custom dimensions and autoplay
#' html4video("media/intro.mov", width = "100%", height = "400px",
#'            autoplay = TRUE, muted = TRUE)
#'
#' # Using copy_paste for non-revealjs documents
#' html4video("media/intro.mov", width = "100%", height = "400px",
#'            autoplay = TRUE, muted = TRUE, copy_paste = TRUE)
#' }
html4video <- function(file_path,
                      width = "70%",
                      height = NULL,
                      autoplay = FALSE,
                      loop = FALSE,
                      muted = FALSE,
                      controls = TRUE,
                      nodownload = TRUE,
                      id = NULL,
                      class = NULL,
                      style = NULL,
                      align = "center",
                      copy_paste = FALSE) {

  # Use internal validator
  validate_file(file_path, type = "video")

  # Get MIME type
  mime_type <- get_mime_type(file_path, category = "video")

  # Build attributes
  attrs <- build_attributes(
    controls = controls,
    autoplay = autoplay,
    loop = loop,
    muted = muted,
    controlsList = if (nodownload && controls) "nodownload" else NULL,
    id = id,
    class = class
  )

  # Build style
  video_style <- build_style(
    width = width,
    height = height,
    custom = style
  )

  # Container alignment
  container_style <- switch(align,
    left = "text-align:left;",
    right = "text-align:right;",
    center = "text-align:center;",
    "text-align:center;"  # default
  )

  # Generate HTML
  html_code <- sprintf(
    '<div style="%s">
    <video %s style="%s">
      <source src="%s" type="%s">
      Your browser does not support the video tag.
    </video>
  </div>',
    container_style,
    attrs,
    video_style,
    file_path,
    mime_type
  )

  # Clean up extra spaces
  html_code <- gsub("\\s+", " ", html_code)

  return(output_html(html_code, copy_paste))
}

# ============================================================================
# File: R/html4image.R
# ============================================================================

#' Embed Image Files in HTML Documents
#'
#' Converts image files (PNG, JPG, GIF, SVG, WebP) into HTML img elements
#' for embedding in Quarto documents, R Markdown, or other HTML outputs.
#'
#' @param file_path Character string. Path to the image file.
#' @param width Character string or NULL. Width of the image.
#' @param height Character string or NULL. Height of the image.
#' @param alt Character string. Alternative text for accessibility (important!).
#' @param caption Character string or NULL. Caption to display below image.
#' @param link Character string or NULL. URL to link the image to.
#' @param id Character string or NULL. HTML id attribute.
#' @param class Character string or NULL. HTML class attribute.
#' @param style Character string or NULL. Additional inline CSS.
#' @param align Character string. Alignment: "center" (default), "left", "right".
#' @param copy_paste Logical. If TRUE, prints raw HTML code to console.
#'
#' @return HTML object for embedding, or NULL if copy_paste=TRUE.
#' @export
#' @examples
#' \dontrun{
#' # Basic usage with alt text
#' html4image("images/plot.png", alt = "Scatter plot of results")
#'
#' # With caption and link
#' html4image("images/photo.jpg",
#'            alt = "Team photo",
#'            caption = "Our team in 2024",
#'            link = "https://example.com")
#' }
html4image <- function(file_path,
                      width = NULL,
                      height = NULL,
                      alt = "",
                      caption = NULL,
                      link = NULL,
                      id = NULL,
                      class = NULL,
                      style = NULL,
                      align = "center",
                      copy_paste = FALSE) {

  # Validate file
  validate_file(file_path, type = "image")

  # Warn if no alt text
  if (alt == "") {
    warning("Consider adding alt text for accessibility", call. = FALSE)
  }

  # Build attributes
  attrs <- build_attributes(
    src = file_path,
    alt = alt,
    id = id,
    class = class
  )

  # Build style
  img_style <- build_style(
    width = width,
    height = height,
    custom = style
  )

  # Container alignment
  container_style <- switch(align,
    left = "text-align:left;",
    right = "text-align:right;",
    center = "text-align:center;",
    "text-align:center;"
  )

  # Build image tag
  img_tag <- sprintf('<img %s style="%s">', attrs, img_style)

  # Wrap in link if provided
  if (!is.null(link)) {
    img_tag <- sprintf('<a href="%s">%s</a>', link, img_tag)
  }

  # Add caption if provided
  if (!is.null(caption)) {
    html_code <- sprintf(
      '<figure style="%s">
      %s
      <figcaption>%s</figcaption>
    </figure>',
      container_style,
      img_tag,
      caption
    )
  } else {
    html_code <- sprintf('<div style="%s">%s</div>', container_style, img_tag)
  }

  # Clean up
  html_code <- gsub("\\s+", " ", html_code)

  return(output_html(html_code, copy_paste))
}

# ============================================================================
# File: R/html4pdf.R
# ============================================================================

#' Embed PDF Files in HTML Documents
#'
#' Creates an iframe or object element to display PDF files in HTML documents.
#'
#' @param file_path Character string. Path to the PDF file.
#' @param width Character string. Width (default "100%").
#' @param height Character string. Height (default "600px").
#' @param method Character string. "iframe" (default) or "object".
#' @param fallback_text Character string. Text shown if PDF cannot be displayed.
#' @param id Character string or NULL. HTML id attribute.
#' @param class Character string or NULL. HTML class attribute.
#' @param style Character string or NULL. Additional inline CSS.
#' @param copy_paste Logical. If TRUE, prints raw HTML code to console.
#'
#' @return HTML object for embedding, or NULL if copy_paste=TRUE.
#' @export
html4pdf <- function(file_path,
                    width = "100%",
                    height = "600px",
                    method = "iframe",
                    fallback_text = "Your browser cannot display this PDF.",
                    id = NULL,
                    class = NULL,
                    style = NULL,
                    copy_paste = FALSE) {

  validate_file(file_path, type = "pdf")

  attrs <- build_attributes(id = id, class = class)
  pdf_style <- build_style(width = width, height = height, custom = style)

  if (method == "iframe") {
    html_code <- sprintf(
      '<iframe src="%s" %s style="%s">%s</iframe>',
      file_path, attrs, pdf_style, fallback_text
    )
  } else {
    html_code <- sprintf(
      '<object data="%s" type="application/pdf" %s style="%s">
        <p>%s <a href="%s">Download PDF</a></p>
      </object>',
      file_path, attrs, pdf_style, fallback_text, file_path
    )
  }

  return(output_html(html_code, copy_paste))
}

# ============================================================================
# File: R/utils.R (Internal helper functions)
# ============================================================================

#' Validate file exists and is correct type
#' @noRd
validate_file <- function(file_path, type = NULL) {
  if (!is.character(file_path) || length(file_path) != 1) {
    stop("file_path must be a single character string", call. = FALSE)
  }

  if (!file.exists(file_path)) {
    stop(sprintf("File not found: '%s'", file_path), call. = FALSE)
  }

  if (!is.null(type)) {
    ext <- tolower(tools::file_ext(file_path))
    valid_exts <- get_valid_extensions(type)

    if (!ext %in% valid_exts) {
      stop(sprintf(
        "Invalid %s file extension: '.%s'\nSupported: %s",
        type, ext, paste(valid_exts, collapse = ", ")
      ), call. = FALSE)
    }
  }
}

#' Get valid file extensions for each type
#' @noRd
get_valid_extensions <- function(type) {
  switch(type,
    video = c("mp4", "mov", "webm", "ogg", "ogv", "avi", "m4v"),
    image = c("png", "jpg", "jpeg", "gif", "svg", "webp", "bmp"),
    audio = c("mp3", "wav", "ogg", "m4a", "flac"),
    pdf = c("pdf"),
    c()
  )
}

#' Get MIME type from file extension
#' @noRd
get_mime_type <- function(file_path, category = NULL) {
  ext <- tolower(tools::file_ext(file_path))

  mime_types <- list(
    # Video
    mp4 = "video/mp4",
    mov = "video/quicktime",
    webm = "video/webm",
    ogg = if (category == "video") "video/ogg" else "audio/ogg",
    ogv = "video/ogg",
    avi = "video/x-msvideo",
    m4v = "video/mp4",
    # Image
    png = "image/png",
    jpg = "image/jpeg",
    jpeg = "image/jpeg",
    gif = "image/gif",
    svg = "image/svg+xml",
    webp = "image/webp",
    bmp = "image/bmp",
    # Audio
    mp3 = "audio/mpeg",
    wav = "audio/wav",
    m4a = "audio/mp4",
    flac = "audio/flac",
    # Document
    pdf = "application/pdf"
  )

  return(mime_types[[ext]])
}

#' Build HTML attributes string
#' @noRd
build_attributes <- function(...) {
  args <- list(...)
  args <- args[!sapply(args, is.null)]

  if (length(args) == 0) return("")

  attrs <- mapply(function(name, value) {
    if (is.logical(value)) {
      if (value) name else NULL
    } else {
      sprintf('%s="%s"', name, as.character(value))
    }
  }, names(args), args, SIMPLIFY = FALSE)

  attrs <- Filter(Negate(is.null), attrs)
  paste(attrs, collapse = " ")
}

#' Build style string
#' @noRd
build_style <- function(width = NULL, height = NULL, custom = NULL) {
  styles <- c()

  if (!is.null(width)) styles <- c(styles, paste0("width:", width))
  if (!is.null(height)) styles <- c(styles, paste0("height:", height))
  if (!is.null(custom)) styles <- c(styles, custom)

  paste(styles, collapse = ";")
}

#' Output HTML or print code
#' @noRd
output_html <- function(html_code, copy_paste = FALSE) {
  if (copy_paste) {
    cat(html_code, "\n")
    invisible(NULL)
  } else {
    htmltools::HTML(html_code)
  }
}


# ============================================================================
# File: R/htmlhelpers-package.R
# ============================================================================

#' @keywords internal
"_PACKAGE"

#' @importFrom htmltools HTML
#' @importFrom tools file_ext
NULL
