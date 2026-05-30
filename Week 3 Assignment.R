# Week 3, Assignment 1
# 
# Jason A. Greene
# GRAD 50500: Foundations in Data Science
# Dr. Yaguang Zhang
# May 31, 2026

## 1. Using the iris dataset...

## a. Make a histogram of the variable Sepal.Width.

hist(iris$Sepal.Width)


## b. Based on the histogram from #1a, which would you expect to be higher, the mean or the median? Why?

# Based on the histogram, I would expect the mean to be higher because the histogram has a "tail" to the right meaning it is right-skewed.

## c. Confirm your answer to #1b by actually finding these values.

# calculate the mean Sepal.Width
sepalMean = mean(iris$Sepal.Width)
# calculate the median Sepal.Width
sepalMedian = median(iris$Sepal.Width)
# output mean and median to the screen, appending \n to start a new line so they 
# don't run together
cat("Mean: ", sepalMean, "\n")
cat("Median: ", sepalMedian, "\n")


## d. Only 27% of the flowers have a Sepal.Width higher than 3.3 cm.

# use quantile function to retrieve the 73rd percentile for Sepal.Width. 27% of
# the dataset will have Sepal.Width greater than that.
quantile(iris$Sepal.Width, c(.73))


## e. Make scatterplots of each pair of the numerical variables in iris (There should be 6 pairs/plots).

# use pairs function to generate scatterplots for all pairs of variables in iris
# I tried just calling pairs, but it included the "Species" column, but passing 
# in 1:4 excluded that column to only display the numerical variables
pairs(iris[1:4], pch = 16)


## f. Based on #1e, which two variables appear to have the strongest relationship? And which two appear to have the weakest relationship?

# Strongest Relationship: Petal.Length and Petal.Width
# Weakest Relationship: Sepal.Length and Sepal.Width

## 2. Using the PlantGrowth dataset...
?PlantGrowth

## a. Make a histogram of the variable weight with breakpoints (bin edges) at every 0.3 units, starting at 3.3.

# retrieve max weight in PlantGrowth
maxWeight = max(PlantGrowth$weight)
# create "bins" in 0.3 increments from 3.3 to the maxWeight + 0.3 to make sure we
# capture maxWeight if it isn't an exact increment of 0.3.
bins = seq(from = 3.3, to = maxWeight + 0.3, by = 0.3)
# generate histogram for weight, setting the breaks to the bins we just created
hist(PlantGrowth$weight, breaks = bins)


## b. Make boxplots of weight separated by group in a single graph.

# use boxplot function to plot weight grouped by group
boxplot(PlantGrowth$weight~PlantGrowth$group)


## c. Based on the boxplots in #2b, approximately what percentage of the "trt1" weights are below the minimum "trt2" weight?

# The minimum trt2 weight looks to be approximately at the same level as the 75th percentile line on the boxplot for trt1, so approximately 75%.

## d. Find the exact percentage of the "trt1" weights that are below the minimum "trt2" weight.

# retrieve the min for all plant weights for plants with group trt2
trt2Min = min(PlantGrowth$weight[PlantGrowth$group == "trt2"])
# retrieve the weights for plants with group trt1
trt1Weights = PlantGrowth$weight[PlantGrowth$group == "trt1"]
# add up the weights for all trt1 weights that are below the trt2 min
trt1WeightsBelow = sum(trt1Weights < trt2Min)
# divide the sum of trt1 weights that are below the trt2 min by the total number 
# of trt1 weights
cat("Percentage of trt1 weights below trt2 minimum weight: ", trt1WeightsBelow / 
      length(trt1Weights) * 100, "\n")


## e. Only including plants with a weight above 5.5, make a barplot of the variable group. Make the barplot colorful using some color palette (in R, try running ?heat.colors and/or check out https://www.r-bloggers.com/palettes-in-r/).
?heat.colors

# retrieve the groups for all plants where the weight is above 5.5 and store in bigplantWeight
bigplantWeight = table(PlantGrowth$group[PlantGrowth$weight > 5.5])
# generate a barplot for the "big plants" and use hcl.colors passing in the # of
# values in bigplantWeight and using the "viridis" palette because it's the first
# one suggested by ?heat.colors
barplot(bigplantWeight, col = hcl.colors(length(bigplantWeight), palette = "viridis"))

