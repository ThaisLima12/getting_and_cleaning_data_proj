title: "Human Activity Recognition Using Smartphones - Data Cleaning Project"
author: "Me"
date: "2025-10-21"

# Human Activity Recognition Using Smartphones - Data Cleaning Project

## Project Overview
This project demonstrates the ability to collect, clean, and organize a dataset for later analysis. The dataset comes from the **UCI Human Activity Recognition Using Smartphones** dataset. The goal is to produce a **tidy dataset** and a **second dataset** with the **average of each variable for each activity and each subject**.

## Dataset
The original dataset contains data collected from the **accelerometers and gyroscopes** of Samsung Galaxy S smartphones worn by 30 volunteers performing 6 activities: WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING. 

- Training set: 70% of participants
- Test set: 30% of participants
- Sensor data includes 561 features derived from time and frequency domain signals.

Original dataset files include:
- `README.txt`, `features_info.txt`, `features.txt`, `activity_labels.txt`
- Training data: `X_train.txt`, `y_train.txt`, `subject_train.txt`
- Test data: `X_test.txt`, `y_test.txt`, `subject_test.txt`

## Script: `run_analysis.R`
This R script performs the following steps:

1. Loads necessary packages (`dplyr`).
2. Reads training and test data.
3. Merges training and test sets into `full_data`.
4. Extracts only the **mean** and **standard deviation** measurements.
5. Replaces activity codes with descriptive activity names.
6. Cleans variable names to make them descriptive and readable.
7. Creates a tidy dataset `tidy_dataset.txt`.
8. Creates a second tidy dataset `tidy_dataset_average.txt` with averages of each variable for each subject and activity.

## How to run
1. Place the unzipped dataset in a folder `data/UCI HAR Dataset/` in your project directory.
2. Open RStudio and run the `run_analysis.R` script.
3. Two output files will be created in your project directory:
   - `tidy_dataset.txt`
   - `tidy_dataset_average.txt`

## Output
- `tidy_dataset.txt`: dataset with all observations and only mean/std measurements.
- `tidy_dataset_average.txt`: dataset grouped by subject and activity with the average of each variable.
