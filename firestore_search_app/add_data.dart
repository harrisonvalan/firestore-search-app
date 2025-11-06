import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';

void main() async {
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // Add sample data
  await FirebaseFirestore.instance.collection('formulas').add({
    'name': 'Pythagorean Theorem',
    'quantity': 10,
    'price': 2.5,
  });
  await FirebaseFirestore.instance.collection('formulas').add({
    'name': 'Quadratic Formula',
    'quantity': 3,
    'price': 4.0,
  });
  print('Sample formulas added to Firestore');
}
