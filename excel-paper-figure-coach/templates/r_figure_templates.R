library(ggplot2)
library(dplyr)
library(readxl)
library(scales)

okabe_ito <- c(
  "#000000", "#E69F00", "#56B4E9", "#009E73",
  "#F0E442", "#0072B2", "#D55E00", "#CC79A7"
)

theme_top_journal <- function(base_family = "Arial", base_size = 10) {
  theme_minimal(base_family = base_family, base_size = base_size) +
    theme(
      panel.grid.minor = element_blank(),
      panel.grid.major = element_line(color = "grey90", linewidth = 0.25),
      axis.line = element_line(color = "black", linewidth = 0.4),
      axis.ticks = element_line(color = "black", linewidth = 0.35),
      legend.title = element_text(size = base_size - 0.3),
      legend.text = element_text(size = base_size - 0.8),
      plot.title = element_text(face = "bold", size = base_size + 1.2),
      plot.subtitle = element_text(size = base_size - 0.2),
      plot.margin = margin(8, 10, 8, 8)
    )
}

# 自动在数据文件同目录导出图（默认 600 dpi）
export_same_dir <- function(plot_obj, data_path, file_stem = "figure", width = 7, height = 5, dpi = 600, device = "tiff") {
  out_dir <- dirname(normalizePath(data_path, winslash = "/", mustWork = FALSE))
  if (!dir.exists(out_dir)) dir.create(out_dir, recursive = TRUE)

  out_file <- file.path(out_dir, paste0(file_stem, ".", device))

  ggsave(
    filename = out_file,
    plot = plot_obj,
    width = width,
    height = height,
    dpi = dpi,
    units = "in",
    compression = ifelse(device == "tiff", "lzw", "none")
  )

  return(out_file)
}

# 1) 组间比较：箱线 + 原始点
plot_compare_box_jitter <- function(data, x_col, y_col, color_col = NULL) {
  gg <- ggplot(data, aes(x = .data[[x_col]], y = .data[[y_col]], color = if (!is.null(color_col)) .data[[color_col]] else .data[[x_col]])) +
    geom_boxplot(outlier.shape = NA, linewidth = 0.45, alpha = 0.15) +
    geom_jitter(width = 0.15, size = 1.8, alpha = 0.75) +
    scale_color_manual(values = okabe_ito) +
    labs(x = x_col, y = y_col) +
    theme_top_journal()
  return(gg)
}

# 2) 趋势：均值线 + CI ribbon
plot_trend_line_ci <- function(data, x_col, y_col, group_col = NULL) {
  pd <- data %>%
    group_by(across(all_of(c(x_col, group_col)))) %>%
    summarise(
      n = n(),
      mean = mean(.data[[y_col]], na.rm = TRUE),
      sd = sd(.data[[y_col]], na.rm = TRUE),
      se = sd / sqrt(n),
      lwr = mean - 1.96 * se,
      upr = mean + 1.96 * se,
      .groups = "drop"
    )

  if (is.null(group_col)) {
    gg <- ggplot(pd, aes(x = .data[[x_col]], y = mean, group = 1)) +
      geom_ribbon(aes(ymin = lwr, ymax = upr), alpha = 0.2, fill = "#56B4E9") +
      geom_line(linewidth = 0.8, color = "#0072B2") +
      geom_point(size = 2.0, color = "#0072B2")
  } else {
    gg <- ggplot(pd, aes(x = .data[[x_col]], y = mean, color = .data[[group_col]], fill = .data[[group_col]])) +
      geom_ribbon(aes(ymin = lwr, ymax = upr), alpha = 0.16, linewidth = 0, show.legend = FALSE) +
      geom_line(linewidth = 0.8) +
      geom_point(size = 2.0)
  }

  gg <- gg +
    scale_color_manual(values = okabe_ito) +
    scale_fill_manual(values = okabe_ito) +
    labs(x = x_col, y = y_col) +
    theme_top_journal()

  return(gg)
}

# 3) 相关：散点 + 线性拟合
plot_scatter_lm <- function(data, x_col, y_col, group_col = NULL) {
  gg <- ggplot(data, aes(x = .data[[x_col]], y = .data[[y_col]], color = if (!is.null(group_col)) .data[[group_col]] else NULL)) +
    geom_point(size = 2.0, alpha = 0.8) +
    geom_smooth(method = "lm", se = TRUE, linewidth = 0.75, color = ifelse(is.null(group_col), "#0072B2", NA)) +
    scale_color_manual(values = okabe_ito) +
    labs(x = x_col, y = y_col) +
    theme_top_journal()
  return(gg)
}

# 4) 分布：直方图 + 密度
plot_distribution_hist_density <- function(data, x_col, bins = 30, fill_color = "#56B4E9") {
  ggplot(data, aes(x = .data[[x_col]])) +
    geom_histogram(aes(y = after_stat(density)), bins = bins, fill = fill_color, alpha = 0.55, color = "white") +
    geom_density(linewidth = 0.9, color = "#0072B2") +
    labs(x = x_col, y = "Density") +
    theme_top_journal()
}

# 使用示例（请替换路径与列名）
# data_path <- "D:/your_project/data.xlsx"
# df <- read_excel(data_path)
# p <- plot_compare_box_jitter(df, x_col = "group", y_col = "value")
# export_same_dir(p, data_path = data_path, file_stem = "fig1_compare", dpi = 600, device = "tiff")
