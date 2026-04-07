# Getting and Cleaning Data Project

This project is part of the Coursera course “Getting and Cleaning Data”.

The goal of this project is to take the Human Activity Recognition dataset and create a tidy dataset that can be used for further analysis.

## Files in this repository

run_analysis.R  
- This script performs the full data cleaning process.

tidy_data.txt  
- This is the final tidy dataset created from the raw data.

CodeBook.md  
- This file explains the variables and the transformations applied to the data.

## What the script does

The script follows these steps:

1. Downloads and loads the dataset  
2. Merges the training and test datasets  
3. Extracts only the mean and standard deviation measurements  
4. Replaces activity numbers with descriptive names  
5. Cleans the variable names to make them more readable  
6. Creates a second tidy dataset with the average of each variable for each subject and activity  

## Output

The final output is tidy_data.txt, which contains the average of each variable for each activity and each subject.