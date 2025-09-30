
# Getting and Cleaning Data Course Project

This repository contains the code for the Getting and Cleaning Data course project. The purpose of this project is to demonstrate the ability to collect, work with, and clean a data set. The goal is to prepare tidy data that can be used for later analysis.

## How the script works

The `run_analysis.R` script performs the following steps:

1.  **Loads the required libraries.** The script loads the `data.table` and `dplyr` libraries.
2.  **Reads the metadata.** The script reads the `features.txt` and `activity_labels.txt` files.
3.  **Reads the training and test data.** The script reads the training and test data from the `train` and `test` folders.
4.  **Merges the training and test sets.** The script merges the training and test sets into one data set.
5.  **Extracts only the measurements on the mean and standard deviation for each measurement.** The script extracts only the measurements on the mean and standard deviation for each measurement.
6.  **Uses descriptive activity names to name the activities in the data set.** The script uses descriptive activity names to name the activities in the data set.
7.  **Appropriately labels the data set with descriptive variable names.** The script labels the data set with descriptive variable names.
8.  **Creates a second, independent tidy data set with the average of each variable for each activity and each subject.** The script creates a second, independent tidy data set with the average of each variable for each activity and each subject.
9.  **Writes the tidy data set to a file.** The script writes the tidy data set to a file named `Tidy.txt`.

## How the files are connected

The `run_analysis.R` script reads the data from the `train` and `test` folders, and then writes the tidy data set to the `Tidy.txt` file. The `CodeBook.md` file describes the variables, the data, and the transformations performed to clean up the data.
