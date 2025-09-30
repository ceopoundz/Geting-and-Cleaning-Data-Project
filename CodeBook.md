
# Code Book

This code book describes the variables, the data, and the transformations performed to clean up the data.

## The Data

The data used in this project is the Human Activity Recognition Using Smartphones Dataset, Version 1.0. The experiments were carried out with a group of 30 volunteers within an age bracket of 19-48 years. Each person performed six activities (WALKING, WALKING_UPSTAIRS, WALKING_DOWNSTAIRS, SITTING, STANDING, LAYING) wearing a smartphone (Samsung Galaxy S II) on the waist. Using its embedded accelerometer and gyroscope, 3-axial linear acceleration and 3-axial angular velocity were captured at a constant rate of 50Hz. The obtained dataset was randomly partitioned into two sets, where 70% of the volunteers were selected for generating the training data and 30% the test data.

## The Variables

The features selected for this database come from the accelerometer and gyroscope 3-axial raw signals tAcc-XYZ and tGyro-XYZ. These time domain signals (prefix 't' to denote time) were captured at a constant rate of 50 Hz. Then they were filtered using a median filter and a 3rd order low pass Butterworth filter with a corner frequency of 20 Hz to remove noise. Similarly, the acceleration signal was then separated into body and gravity acceleration signals (tBodyAcc-XYZ and tGravityAcc-XYZ) using another low pass Butterworth filter with a corner frequency of 0.3 Hz.

Subsequently, the body linear acceleration and angular velocity were derived in time to obtain Jerk signals (tBodyAccJerk-XYZ and tBodyGyroJerk-XYZ). Also the magnitude of these three-dimensional signals were calculated using the Euclidean norm (tBodyAccMag, tGravityAccMag, tBodyAccJerkMag, tBodyGyroMag, tBodyGyroJerkMag).

Finally a Fast Fourier Transform (FFT) was applied to some of these signals producing fBodyAcc-XYZ, fBodyAccJerk-XYZ, fBodyGyro-XYZ, fBodyAccJerkMag, fBodyGyroMag, fBodyGyroJerkMag. (Note the 'f' to indicate frequency domain signals).

These signals were used to estimate variables of the feature vector for each pattern:
'-XYZ' is used to denote 3-axial signals in the X, Y and Z directions.

*   tBodyAcc-XYZ
*   tGravityAcc-XYZ
*   tBodyAccJerk-XYZ
*   tBodyGyro-XYZ
*   tBodyGyroJerk-XYZ
*   tBodyAccMag
*   tGravityAccMag
*   tBodyAccJerkMag
*   tBodyGyroMag
*   tBodyGyroJerkMag
*   fBodyAcc-XYZ
*   fBodyAccJerk-XYZ
*   fBodyGyro-XYZ
*   fBodyAccMag
*   fBodyAccJerkMag
*   fBodyGyroMag
*   fBodyGyroJerkMag

The set of variables that were estimated from these signals are:

*   mean(): Mean value
*   std(): Standard deviation

## Transformations

The following transformations were performed to clean up the data:

1.  **Merged the training and the test sets to create one data set.** The training and test sets were merged to create one data set.
2.  **Extracted only the measurements on the mean and standard deviation for each measurement.** Only the measurements on the mean and standard deviation for each measurement were extracted.
3.  **Used descriptive activity names to name the activities in the data set.** The activity names were used to name the activities in the data set.
4.  **Appropriately labeled the data set with descriptive variable names.** The data set was labeled with descriptive variable names.
5.  **Created a second, independent tidy data set with the average of each variable for each activity and each subject.** A second, independent tidy data set was created with the average of each variable for each activity and each subject.

## The Tidy Data Set

The tidy data set contains the average of each variable for each activity and each subject. The data set is in a long format, with each row representing a single observation. The variables are:

*   **Subject**: The subject who performed the activity.
*   **Activity**: The activity that was performed.
*   **TimeBodyAccelerometerMean-X**: The average of the time body accelerometer mean in the X direction.
*   **TimeBodyAccelerometerMean-Y**: The average of the time body accelerometer mean in the Y direction.
*   **TimeBodyAccelerometerMean-Z**: The average of the time body accelerometer mean in the Z direction.
*   **TimeBodyAccelerometerSTD-X**: The average of the time body accelerometer standard deviation in the X direction.
*   **TimeBodyAccelerometerSTD-Y**: The average of the time body accelerometer standard deviation in the Y direction.
*   **TimeBodyAccelerometerSTD-Z**: The average of the time body accelerometer standard deviation in the Z direction.
*   ...
