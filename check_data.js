const admin = require('firebase-admin');

// Path to your service account key
const serviceAccount = require('./serviceAccountKey.json');

admin.initializeApp({
  credential: admin.credential.cert(serviceAccount),
  databaseURL: 'https://persistence-storage.firebaseio.com' // Replace with your database URL if different
});

const db = admin.firestore();

async function checkData() {
  try {
    const querySnapshot = await db.collection('attendance').get();
    console.log('Number of attendance documents:', querySnapshot.size);
    querySnapshot.forEach((doc) => {
      console.log('Document ID:', doc.id, 'Data:', doc.data());
    });
  } catch (error) {
    console.error('Error fetching data:', error);
  } finally {
    admin.app().delete();
  }
}

checkData();
