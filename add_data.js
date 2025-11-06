const admin = require('firebase-admin');

// Path to your service account key
const serviceAccount = require('./serviceAccountKey.json');

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount),
  databaseURL: 'https://persistence-storage.firebaseio.com' // Replace with your database URL if different
});

const db = admin.firestore();

async function addSampleData() {
  try {
    await db.collection('attendance').add({
      studentName: 'John Doe',
      date: '2024-01-15',
      status: 'Present',
      className: 'Math',
      notes: 'On time',
    });
    await db.collection('attendance').add({
      studentName: 'Jane Smith',
      date: '2024-01-15',
      status: 'Present',
      className: 'Science',
      notes: 'Participated actively',
    });
    await db.collection('attendance').add({
      studentName: 'Bob Johnson',
      date: '2024-01-15',
      status: 'Absent',
      className: 'Math',
      notes: 'Sick leave',
    });
    await db.collection('attendance').add({
      studentName: 'Alice Brown',
      date: '2024-01-15',
      status: 'Late',
      className: 'Science',
      notes: 'Arrived 15 minutes late',
    });
    await db.collection('attendance').add({
      studentName: 'Charlie Wilson',
      date: '2024-01-15',
      status: 'Present',
      className: 'Math',
      notes: 'Completed homework',
    });
    console.log('Sample attendance records added to Firestore');
  } catch (error) {
    console.error('Error adding data:', error);
  } finally {
    admin.app().delete();
  }
}

addSampleData();
