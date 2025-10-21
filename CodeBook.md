
title: "CodeBook: Human Activity Recognition Using Smartphones"
author: "Me"
date: "2025-10-21"

# CodeBook: Human Activity Recognition Using Smartphones

## 1. Dataset Description
The dataset contains sensor data collected from 30 subjects performing 6 activities. Each record represents a 2.56-second window of sensor measurements. 

- **Subjects:** 1 to 30
- **Activities:** WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING
- **Measurements:** 561 features extracted from accelerometer and gyroscope signals in time and frequency domain.

---

## 2. Variables

### Subject
- Column: `subject`
- Type: Integer
- Description: Identifier of the subject who performed the activity (1–30)

### Activity
- Column: `activity`
- Type: Factor
- Description: Activity performed by the subject
- Levels: WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING

### Feature variables
- Columns: All remaining columns in the dataset
- Type: Numeric
- Description: Sensor measurements of the following signals:
  - `TimeBodyAccelerometer_*`, `TimeGravityAccelerometer_*`
  - `TimeBodyAccelerometerJerk_*`, `TimeBodyGyroscope_*`, `TimeBodyGyroscopeJerk_*`
  - `TimeBodyAccelerometerMagnitude`, `TimeBodyAccelerometerJerkMagnitude`, etc.
  - `FrequencyBodyAccelerometer_*`, `FrequencyBodyGyroscope_*`, etc.
- Selected only variables containing `mean()` or `std()` from the original dataset

---

## 3. Transformations and Cleaning
1. **Merging datasets**: Training and test datasets were combined into `full_data`.
2. **Column selection**: Only mean() and std() measurements were kept along with `subject` and `activity`.
3. **Activity labeling**: Numeric codes replaced by descriptive factor levels.
4. **Variable renaming**:  
   - Remove `()` and `-`  
   - Expand abbreviations: `Acc` → `Accelerometer`, `Gyro` → `Gyroscope`, `Mag` → `Magnitude`  
   - Prefix `t` → `Time`, `f` → `Frequency`
5. **Creation of tidy datasets**:
   - `tidy_dataset.txt`: filtered and cleaned dataset
   - `tidy_dataset_average.txt`: dataset grouped by subject and activity with the mean of each variable

---

## 4. Output
- `tidy_dataset.txt`: ready for analysis
- `tidy_dataset_average.txt`: independent tidy dataset for further aggregation or modeling
