# Download and unzip the dataset
download.file(
  "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip",
  "dataset.zip"
)

unzip("dataset.zip")

#Read files

features <- read.table(file.choose())
activities <- read.table(file.choose())

  #Training data
x_train <- read.table (file.choose())
y_train <- read.table(file.choose())
subject_train <- read.table(file.choose())

  #Test data
x_test <- read.table (file.choose())
y_test <- read.table(file.choose())
subject_test <- read.table (file.choose())

# Name the columns 

colnames(x_train) <- features$V2
colnames(x_test) <- features$V2
colnames (y_train) <- "Activity"
colnames (y_test) <- "Activity"
colnames(subject_train) <- "Subject"
colnames(subject_test) <- "Subject"

# Merges the training and the test sets to create one data set.

x_data <- rbind(x_train, x_test)
y_data <- rbind(y_train, y_test)
subject_data <- rbind (subject_train, subject_test)
merged_data <- cbind(subject_data, y_data, x_data)

# Extracts only the measurements on the mean and standard deviation for each measurement. 

mean_std <- grep ("mean\\(\\)|std\\(\\)", names(merged_data))
tidy_data <- merged_data[, c(1,2, mean_std)]

# Uses descriptive activity names to name the activities in the data set

tidy_data$Activity <- factor(tidy_data$Activity, levels = activities$V1, labels = activities$V2)

# Appropriately labels the data set with descriptive variable names. 
names(tidy_data) <- gsub("^t", "Time", names(tidy_data))
names(tidy_data) <- gsub("^f", "Frequency",names(tidy_data))
names(tidy_data) <- gsub ("Acc", "Accelerometer", names(tidy_data))
names(tidy_data) <- gsub("Gyro", "Gyroscope", names(tidy_data))
names(tidy_data) <- gsub("Mag", "Magnitude", names(tidy_data))
names(tidy_data) <- gsub("BodyBody", "Body", names(tidy_data))

# From the data set in step 4, creates a second, independent tidy data set with the average of each variable for each activity and each subject.

library (dplyr)
final_data <- tidy_data %>%
  group_by (Subject, Activity) %>%
  summarise(across(everything(), mean), .groups = "drop")

write.table(final_data, "tidy_dataset.txt", row.names = FALSE)