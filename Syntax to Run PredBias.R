###This syntax file will run the PredBias Function.
###You first need to run the PredBias Function.R syntax
###to load the PredBias function into R's memory.


####Load data
##Set working directory (file location)
###Insert the directory you are using into the portion in quotes below.
###The input datafile should be in this directory and the results output file 
###will also be saved here

setwd("C:/PredBias")

###The input data file should be saved as a .csv
###comma-separated file.  Place the name of the
###input data file into the quotes below
###You can leave the R data file name as PredBiasData
###or rename it to something else

PredBiasData<-read_csv("SampleData.csv")

###This statement runs the PredBias Function.
###You should modify the text as necessary
###The first portion in parentheses is the R input data
###file specified above.  The next two portions are the 
###variable names for the test and the criterion.  The last
###portion is the name of the output file.


PredBiasOutput<-PredBias(PredBiasData, "test", "criterion", "SampleOutput.csv", 
                         "SampleScatterPlot.png", "SamplePredictorHistogram.png",
                         "SampleCriterionHistogram.png",
                         display_plots = FALSE)

### PNG files are always written. Set display_plots = TRUE to also show plots
### in the active graphics device (e.g., RStudio Plots pane).
### PredBiasOutput is a named list of tibbles/plots, e.g.:
### PredBiasOutput$gulliksen_wilks
### PredBiasOutput$cleary
### PredBiasOutput$differential_validity
### PredBiasOutput$all_results
### PredBiasOutput$plots$scatterplot
