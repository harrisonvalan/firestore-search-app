import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'firebase_options.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: kIsWeb ? DefaultFirebaseOptions.web : DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Attendance Search',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const AttendanceSearchPage(),
    );
  }
}

class AttendanceSearchPage extends StatefulWidget {
  const AttendanceSearchPage({super.key});

  @override
  _AttendanceSearchPageState createState() => _AttendanceSearchPageState();
}

class _AttendanceSearchPageState extends State<AttendanceSearchPage> {
  final TextEditingController _controller = TextEditingController();
  String _result = '';
  bool _isLoading = false;

  Future<void> _searchAttendance() async {
    setState(() {
      _isLoading = true;
      _result = '';
    });

    String studentName = _controller.text.trim();
    if (studentName.isEmpty) {
      setState(() {
        _result = 'Please enter a student name.';
        _isLoading = false;
      });
      return;
    }

    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection('attendance')
          .where('studentName', isEqualTo: studentName)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        var doc = querySnapshot.docs.first;
        Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
        String studentName = data['studentName'] ?? 'Unknown';
        String date = data['date'] ?? 'N/A';
        String status = data['status'] ?? 'Unknown';
        String className = data['className'] ?? 'N/A';
        String notes = data['notes'] ?? '';

        String display = 'Student Name: $studentName\nDate: $date\nStatus: $status\nClass: $className';
        if (notes.isNotEmpty) {
          display += '\nNotes: $notes';
        }

        if (status == 'Absent') {
          display += '\nAbsent!';
        }

        setState(() {
          _result = display;
          _isLoading = false;
        });
      } else {
        setState(() {
          _result = 'Student not found';
          _isLoading = false;
        });
      }
    } catch (e) {
      setState(() {
        _result = 'Error: ${e.toString()}';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Attendance Search'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Enter student name',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: _isLoading ? null : _searchAttendance,
              child: _isLoading ? const CircularProgressIndicator() : const Text('Search'),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  _result,
                  style: TextStyle(
                    color: _result.contains('Absent!') ? Colors.red : Colors.black,
                    fontSize: 16,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
