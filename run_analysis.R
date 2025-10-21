# ===============================
# run_analysis.R
# ===============================
# This script performs the following steps:
# 1. Loads necessary packages
# 2. Reads the training and test data from the UCI HAR Dataset
# 3. Merges the training and test sets into one dataset (full_data)
# 4. Extracts only the measurements on the mean and standard deviation
# 5. Replaces activity codes with descriptive activity names
# 6. Cleans variable names to make them more descriptive
# 7. Creates a tidy dataset with all observations
# 8. Creates a second tidy dataset with the average of each variable
#    for each activity and each subject
# ===============================

# ----- 1. Load packages -----
# Install dplyr if not already installed
if (!require(dplyr)) {
  install.packages("dplyr")
  library(dplyr)
} else {
  library(dplyr)
}

# ----- 2. Read files -----
# Set data folder path
data_path <- "data/UCI HAR Dataset/"

# Features and activity labels
features <- read.table(paste0(data_path, "features.txt"), col.names = c("index", "feature"))
activity_labels <- read.table(paste0(data_path, "activity_labels.txt"), col.names = c("code", "activity"))

# Training data
X_train <- read.table(paste0(data_path, "train/X_train.txt"))
y_train <- read.table(paste0(data_path, "train/y_train.txt"), col.names = "activity")
subject_train <- read.table(paste0(data_path, "train/subject_train.txt"), col.names = "subject")

# Test data
X_test <- read.table(paste0(data_path, "test/X_test.txt"))
y_test <- read.table(paste0(data_path, "test/y_test.txt"), col.names = "activity")
subject_test <- read.table(paste0(data_path, "test/subject_test.txt"), col.names = "subject")

# ----- 3. Assign feature names to columns -----
colnames(X_train) <- features$feature
colnames(X_test)  <- features$feature

# ----- 4. Merge training and test sets into full_data -----
train_data <- cbind(subject_train, y_train, X_train)
test_data  <- cbind(subject_test, y_test, X_test)
full_data  <- rbind(train_data, test_data)

# ----- 5. Select only mean() and std() columns -----
# Include subject and activity columns
cols_to_keep <- grepl("mean\\(\\)|std\\(\\)|subject|activity", colnames(full_data))
data_mean_std <- full_data[, cols_to_keep]

# ----- 6. Replace activity codes with descriptive names -----
data_mean_std$activity <- factor(data_mean_std$activity, 
                                 levels = activity_labels$code, 
                                 labels = activity_labels$activity)

# ----- 7. Clean variable names -----
names(data_mean_std) <- gsub("\\()", "", names(data_mean_std))  # remove ()
names(data_mean_std) <- gsub("-", "_", names(data_mean_std))    # replace - with _
names(data_mean_std) <- gsub("^t", "Time", names(data_mean_std))
names(data_mean_std) <- gsub("^f", "Frequency", names(data_mean_std))
names(data_mean_std) <- gsub("Acc", "Accelerometer", names(data_mean_std))
names(data_mean_std) <- gsub("Gyro", "Gyroscope", names(data_mean_std))
names(data_mean_std) <- gsub("Mag", "Magnitude", names(data_mean_std))
names(data_mean_std) <- gsub("BodyBody", "Body", names(data_mean_std))  # fix duplicate

# ----- 8. Create the tidy dataset -----
tidy_data <- data_mean_std
write.table(tidy_data, "tidy_dataset.txt", row.names = FALSE)

# ----- 9. Create the second dataset with averages -----
tidy_avg <- tidy_data %>%
  group_by(subject, activity) %>%
  summarise(across(everything(), mean))

write.table(tidy_avg, "tidy_dataset_average.txt", row.names = FALSE)