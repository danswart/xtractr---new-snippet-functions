# ============================================================================
# Examples for html4video function
# ============================================================================

#' @examples
#' \dontrun{
#' # Basic usage - embed a video centered with default 70% width
#' html4video("media/presentation.mp4")
#' 
#' # Full-width video with custom height
#' html4video("media/banner.mov", width = "100%", height = "400px")
#' 
#' # Background video loop (no controls, autoplays muted)
#' html4video("media/background.mp4", 
#'            autoplay = TRUE, 
#'            loop = TRUE, 
#'            muted = TRUE, 
#'            controls = FALSE,
#'            width = "100%")
#' 
#' # Left-aligned video with ID for CSS styling
#' html4video("media/tutorial.webm",
#'            width = "560px",
#'            height = "315px",
#'            align = "left",
#'            id = "tutorial-video",
#'            class = "video-border")
#' 
#' # Generate HTML code for manual insertion in Quarto
#' html4video("media/demo.mp4", 
#'            width = "80%",
#'            copy_paste = TRUE)
#' # Output: <div style="text-align:center;"><video controls...
#' 
#' # Video that starts automatically (most browsers require muted=TRUE)
#' html4video("media/intro.mp4",
#'            autoplay = TRUE,
#'            muted = TRUE,
#'            nodownload = FALSE)  # Allow downloads
#' 
#' # Custom styling with additional CSS
#' html4video("media/featured.mp4",
#'            width = "100%",
#'            style = "border-radius:10px;box-shadow:0 4px 6px rgba(0,0,0,0.1)")
#' }

# ============================================================================
# Examples for html4image function  
# ============================================================================

#' @examples
#' \dontrun{
#' # Basic usage with accessibility text (important!)
#' html4image("images/plot.png", 
#'            alt = "Scatter plot showing correlation between x and y")
#' 
#' # Responsive image that scales with container
#' html4image("images/banner.jpg",
#'            width = "100%",
#'            height = "auto",
#'            alt = "Company banner")
#' 
#' # Thumbnail with link to full size
#' html4image("images/thumbnail.jpg",
#'            width = "200px",
#'            alt = "Click for full size",
#'            link = "images/fullsize.jpg")
#' 
#' # Figure with caption
#' html4image("figures/fig1.png",
#'            alt = "Study results",
#'            caption = "Figure 1: Primary outcomes by treatment group",
#'            width = "80%")
#' 
#' # Left-aligned image with text wrapping (use with CSS)
#' html4image("images/portrait.jpg",
#'            width = "300px",
#'            align = "left",
#'            alt = "Author portrait",
#'            class = "float-left",
#'            style = "margin-right:20px")
#' 
#' # Generate HTML for manual insertion
#' html4image("images/logo.svg",
#'            width = "150px",
#'            alt = "Company logo",
#'            copy_paste = TRUE)
#' # Output: <div style="text-align:center;"><img src="images/logo.svg"...
#' 
#' # Gallery image with ID for JavaScript interaction
#' html4image("gallery/photo1.jpg",
#'            alt = "Gallery image 1",
#'            id = "gallery-1",
#'            class = "gallery-item",
#'            width = "400px")
#' 
#' # Animated GIF with custom styling
#' html4image("images/loading.gif",
#'            alt = "Loading animation",
#'            width = "50px",
#'            style = "display:inline-block;vertical-align:middle")
#' }

# ============================================================================
# Examples for html4pdf function
# ============================================================================

#' @examples  
#' \dontrun{
#' # Basic PDF embed with default size
#' html4pdf("documents/report.pdf")
#' 
#' # Full-page PDF viewer
#' html4pdf("documents/thesis.pdf",
#'          width = "100%",
#'          height = "800px")
#' 
#' # Embedded PDF with custom dimensions
#' html4pdf("slides/presentation.pdf",
#'          width = "900px",
#'          height = "600px",
#'          id = "main-presentation")
#' 
#' # Using object method instead of iframe
#' html4pdf("documents/manual.pdf",
#'          method = "object",
#'          fallback_text = "Please download the manual to view it.")
#' 
#' # Small inline PDF preview
#' html4pdf("forms/application.pdf",
#'          width = "500px",
#'          height = "400px",
#'          class = "pdf-preview")
#' 
#' # Generate HTML code for Quarto raw block
#' html4pdf("documents/appendix.pdf",
#'          width = "100%",
#'          height = "700px",
#'          copy_paste = TRUE)
#' # Output: <iframe src="documents/appendix.pdf" style="width:100%;...
#' 
#' # PDF with custom styling
#' html4pdf("reports/quarterly.pdf",
#'          width = "100%",
#'          height = "650px",
#'          style = "border:2px solid #ccc;border-radius:8px")
#' 
#' # Compact PDF viewer for sidebar
#' html4pdf("docs/quickref.pdf",
#'          width = "350px",
#'          height = "500px",
#'          id = "sidebar-pdf")
#' }

# ============================================================================
# Common Quarto/R Markdown Usage Patterns
# ============================================================================

# In Quarto documents (.qmd files):
# --------------------------------

# 1. INLINE RENDERING (most common):
# ```{r}
# html4video("media/demo.mp4", width = "80%")
# ```

# 2. COPY-PASTE METHOD (for raw HTML blocks):
# ```{r}
# html4video("media/demo.mp4", width = "80%", copy_paste = TRUE)
# ```
# Then paste the output into:
# ```{=html}
# <div style="text-align:center;"><video controls ...>
# ```

# 3. IN LOOPS (generating multiple items):
# ```{r results='asis'}
# video_files <- list.files("media", pattern = "\\.mp4$", full.names = TRUE)
# for (video in video_files) {
#   print(html4video(video, width = "50%"))
#   cat("\n\n")  # Add spacing between videos
# }
# ```

# 4. CONDITIONAL DISPLAY:
# ```{r}
# if (include_video) {
#   html4video("media/results.mp4", width = "90%")
# }
# ```

# 5. WITH CUSTOM CSS (in document header):
# ---
# format:
#   html:
#     css: styles.css
# ---
# 
# ```{r}
# html4image("images/photo.jpg", 
#            class = "custom-image", 
#            id = "hero-image")
# ```

# 6. TABSET EXAMPLE:
# ::: {.panel-tabset}
# ## Video
# ```{r}
# html4video("media/demo.mp4")
# ```
# 
# ## Slides  
# ```{r}
# html4pdf("slides/deck.pdf", height = "500px")
# ```
# :::

# 7. TWO-COLUMN LAYOUT:
# :::: {.columns}
# ::: {.column width="50%"}
# ```{r}
# html4image("images/before.png", alt = "Before")
# ```
# :::
# ::: {.column width="50%"}
# ```{r}
# html4image("images/after.png", alt = "After")
# ```
# :::
# ::::