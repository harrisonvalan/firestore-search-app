# Student Attendance Search

A Flutter application that searches for student attendance information in Google Firestore database.

## Features

- Search for attendance records by student name in Firestore
- Display attendance details (studentName, date, status, className, notes)
- Show red "Absent!" warning for absent students
- Display "Student not found" for non-existent students

## Setup

1. Manually add attendance documents to the 'attendance' collection in Firestore with fields:
   - studentName (String)
   - date (String, YYYY-MM-DD format)
   - status (String: Present, Absent, Late)
   - className (String)
   - notes (String, optional)

2. Run the app and enter a student name to search.

## Sample Data

Use the provided `add_data.js` script to add sample attendance records to Firestore:
- John Doe (Present, Math)
- Jane Smith (Present, Science)
- Bob Johnson (Absent, Math) - Absent!
- Alice Brown (Late, Science)
- Charlie Wilson (Present, Math)
