library(shiny)
library(ggplot2)

# ---------- FUNCTIONS ----------

sample_size <- function(W, S, Z, B) {
  ceiling((Z^2 * sum((W^2) * (S^2))) / (B^2))
}

alloc_proportional <- function(n, W) {
  round(n * W)
}

alloc_neyman <- function(n, W, S) {
  round(n * (W * S) / sum(W * S))
}

alloc_optimized <- function(n, W, S, c, t) {
  round(n * (W * S / sqrt(c * t)) / sum(W * S / sqrt(c * t)))
}

# ---------- UI ----------

ui <- fluidPage(
  titlePanel("Stratified Sampling – Sample Size & Allocation"),
  
  sidebarPanel(
    sliderInput("Z", "Confidence Level (Z value)",
                min = 1.64, max = 2.58, value = 1.96, step = 0.01),
    sliderInput("B", "Sampling Bias / Allowable Error",
                min = 1, max = 10, value = 5),
    actionButton("calc", "Calculate Allocation")
  ),
  
  mainPanel(
    h4("Sample Allocation Table"),
    tableOutput("table"),
    br(),
    h4("Comparison of Allocation Methods"),
    plotOutput("plot")
  )
)

# ---------- SERVER ----------

server <- function(input, output) {
  
  results <- eventReactive(input$calc, {
    
    Nh <- c(500, 300, 200)
    Sh <- c(10, 15, 20)
    ch <- c(5, 8, 10)
    th <- c(1, 1.5, 2)
    
    W <- Nh / sum(Nh)
    n <- sample_size(W, Sh, input$Z, input$B)
    
    data.frame(
      Stratum = factor(c("Stratum 1", "Stratum 2", "Stratum 3")),
      Proportional = alloc_proportional(n, W),
      Neyman = alloc_neyman(n, W, Sh),
      Optimized = alloc_optimized(n, W, Sh, ch, th)
    )
  })
  
  output$table <- renderTable({
    results()
  })
  
  output$plot <- renderPlot({
    df <- results()
    df_long <- reshape2::melt(df, id.vars = "Stratum")
    
    ggplot(df_long, aes(x = Stratum, y = value, fill = variable)) +
      geom_bar(stat = "identity", position = "dodge") +
      labs(x = "Strata", y = "Sample Size", fill = "Allocation Method") +
      theme_minimal()
  })
}

shinyApp(ui, server)
