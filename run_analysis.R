# Clear environment
rm(list = ls())

# Create data folder
dir.create("data", showWarnings = FALSE)

# Download dataset
fileUrl <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
download.file(fileUrl, destfile = "data/dataset.zip", method = "auto")

# Unzip dataset
unzip("data/dataset.zip", exdir = "data")

# Set path
path <- "data/UCI HAR Dataset"

# Load files
features <- read.table(paste0(path, "/features.txt"), stringsAsFactors = FALSE)
activity_labels <- read.table(paste0(path, "/activity_labels.txt"))

X_train <- read.table(paste0(path, "/train/X_train.txt"))
y_train <- read.table(paste0(path, "/train/y_train.txt"))
subject_train <- read.table(paste0(path, "/train/subject_train.txt"))

X_test <- read.table(paste0(path, "/test/X_test.txt"))
y_test <- read.table(paste0(path, "/test/y_test.txt"))
subject_test <- read.table(paste0(path, "/test/subject_test.txt"))

# Merge data
X <- rbind(X_train, X_test)
y <- rbind(y_train, y_test)
subject <- rbind(subject_train, subject_test)

colnames(X) <- features$V2
data <- cbind(subject, y, X)
colnames(data)[1:2] <- c("subject", "activity")

# Extract mean and std
mean_std_cols <- grep("mean\\(\\)|std\\(\\)", names(data))
data_mean_std <- data[, c(1, 2, mean_std_cols)]

# Add activity names
data_mean_std$activity <- factor(
  data_mean_std$activity,
  levels = activity_labels$V1,
  labels = activity_labels$V2
)

# Clean variable names
names(data_mean_std) <- gsub("\\(\\)", "", names(data_mean_std))
names(data_mean_std) <- gsub("-", "", names(data_mean_std))
names(data_mean_std) <- gsub("^t", "Time", names(data_mean_std))
names(data_mean_std) <- gsub("^f", "Frequency", names(data_mean_std))
names(data_mean_std) <- gsub("Acc", "Accelerometer", names(data_mean_std))
names(data_mean_std) <- gsub("Gyro", "Gyroscope", names(data_mean_std))
names(data_mean_std) <- gsub("Mag", "Magnitude", names(data_mean_std))
names(data_mean_std) <- gsub("BodyBody", "Body", names(data_mean_std))

# Create tidy dataset
library(dplyr)

tidy_data <- data_mean_std %>%
  group_by(subject, activity) %>%
  summarise_all(mean)

# Export
write.table(tidy_data, "tidy_data.txt", row.names = FALSE)