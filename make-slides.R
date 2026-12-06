# make slides for multilevel-slides
# from materials in multilevel-workshop

library(quarto)

# clustering

file.copy(from = "../multilevel-workshop/clustering.qmd",
          to = "clustering.qmd",
          overwrite = TRUE)

write("# References", 
      file = "clustering.qmd", 
      append = TRUE)

quarto::quarto_render(
  input = "clustering.qmd",
  output_format = "revealjs",
  metadata = yaml::yaml.load_file("clustering.yml"))

# multilevel structure

file.copy(from = "../multilevel-workshop/multilevel-structure.qmd",
          to = "multilevel-structure.qmd",
          overwrite = TRUE)

write("# References", 
      file = "multilevel-structure.qmd", 
      append = TRUE)

quarto::quarto_render(
  input = "multilevel-structure.qmd",
  output_format = "revealjs",
  metadata = yaml::yaml.load_file("multilevel-structure.yml"))

# simulated multilevel data

file.copy(from = "../multilevel-workshop/simulated_multilevel_data.dta",
          to = "simulated_multilevel_data.dta",
          overwrite = TRUE)

file.copy(from = "../multilevel-workshop/simulated-multilevel-data.qmd",
          to = "simulated-multilevel-data.qmd",
          overwrite = TRUE)

write("# References", 
      file = "simulated-multilevel-data.qmd", 
      append = TRUE)

quarto::quarto_render(
  input = "simulated-multilevel-data.qmd",
  output_format = "revealjs",
  metadata = yaml::yaml.load_file("simulated-multilevel-data.yml"))

# multilevel workshop

# file.copy(from = "../multilevel-workshop/multilevel-workshop.qmd",
#           to = "multilevel-workshop.qmd",
#           overwrite = TRUE)
# 
# quarto::quarto_render(
#   input = "multilevel-workshop.qmd",
#   output_format = "revealjs",
#   metadata = yaml::yaml.load_file("multilevel-workshop.yml"))


