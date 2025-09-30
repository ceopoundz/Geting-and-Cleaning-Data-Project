
# Loads the core libraries—data.table for fast big-data handling and dplyr for clear data manipulation.
library(data.table)
library(dplyr)

# Reads the dataset metadata, including feature names and activity labels, to use later for descriptive naming
featureNames <- read.table("features.txt")
activityLabels <- read.table("activity_labels.txt", header = FALSE)

# Loads the training data: subject IDs, activity labels, and recorded features.
subjectTrain <- read.table("train/subject_train.txt", header = FALSE)
activityTrain <- read.table("train/y_train.txt", header = FALSE)
featuresTrain <- read.table("train/X_train.txt", header = FALSE)

# Loads the test data in the same way as the training data: subject IDs, activities, and features.
subjectTest <- read.table("test/subject_test.txt", header = FALSE)
activityTest <- read.table("test/y_test.txt", header = FALSE)
featuresTest <- read.table("test/X_test.txt", header = FALSE)

# Merges the training and test sets by combining subject, activity, and feature data into one dataset.
subject <- rbind(subjectTrain, subjectTest)
activity <- rbind(activityTrain, activityTest)
features <- rbind(featuresTrain, featuresTest)

# Assigns descriptive column names to the features using the loaded feature names.
colnames(features) <- t(featureNames[2])

# I am also giving descriptive names to the "subject" and "activity" columns.
colnames(subject) <- "Subject"
colnames(activity) <- "Activity"

# Combines subject, activity, and features into one complete dataset for analysis.
completeData <- cbind(features, activity, subject)


# Selects only the mean and standard deviation columns, keeping subject and activity too.
columnsWithMeanSTD <- grep(".*Mean.*|.*Std.*", names(completeData), ignore.case=TRUE)
requiredColumns <- c(columnsWithMeanSTD, 562, 563)
dataWithMeanSTD <- completeData[,requiredColumns]

# Replaces numeric activity codes with descriptive activity names.
dataWithMeanSTD$Activity <- as.character(dataWithMeanSTD$Activity)
for (i in 1:6){
dataWithMeanSTD$Activity[dataWithMeanSTD$Activity == i] <- as.character(activityLabels[i,2])
}
dataWithMeanSTD$Activity <- as.factor(dataWithMeanSTD$Activity)

# I am now cleaning up the column names to make them more descriptive.
names(dataWithMeanSTD)<-gsub("Acc", "Accelerometer", names(dataWithMeanSTD))
names(dataWithMeanSTD)<-gsub("Gyro", "Gyroscope", names(dataWithMeanSTD))
names(dataWithMeanSTD)<-gsub("BodyBody", "Body", names(dataWithMeanSTD))
names(dataWithMeanSTD)<-gsub("Mag", "Magnitude", names(dataWithMeanSTD))
names(dataWithMeanSTD)<-gsub("^t", "Time", names(dataWithMeanSTD))
names(dataWithMeanSTD)<-gsub("^f", "Frequency", names(dataWithMeanSTD))
names(dataWithMeanSTD)<-gsub("tBody", "TimeBody", names(dataWithMeanSTD))
names(dataWithMeanSTD)<-gsub("-mean()", "Mean", names(dataWithMeanSTD), ignore.case = TRUE)
names(dataWithMeanSTD)<-gsub("-std()", "STD", names(dataWithMeanSTD), ignore.case = TRUE)
names(dataWithMeanSTD)<-gsub("-freq()", "Frequency", names(dataWithMeanSTD), ignore.case = TRUE)
names(dataWithMeanSTD)<-gsub("angle", "Angle", names(dataWithMeanSTD))
names(dataWithMeanSTD)<-gsub("gravity", "Gravity", names(dataWithMeanSTD))

# Creates a tidy dataset with the average of each variable grouped by subject and activity.
dataWithMeanSTD$Subject <- as.factor(dataWithMeanSTD$Subject)
dataWithMeanSTD <- data.table(dataWithMeanSTD)
tidyData <- aggregate(. ~Subject + Activity, dataWithMeanSTD, mean)
tidyData <- tidyData[order(tidyData$Subject,tidyData$Activity),]

# Finally, I am writing the tidy data set to a file named "Tidy.txt".
write.table(tidyData, file = "Tidy.txt", row.names = FALSE)
