import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  final List<Map<String, dynamic>> students = const [
    {'name': 'Liam Cruz', 'grade': 'Grade 10'},
    {'name': 'Ava Reyes', 'grade': 'Grade 11'},
    {'name': 'Noah Santos', 'grade': 'Grade 12'},
    {'name': 'Emma Dela Cruz', 'grade': 'Grade 10'},
  ];

  void onMessagePressed(BuildContext context, String studentName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Message sent to $studentName!')),
    );
  }

  void onStudentTapped(BuildContext context, Map<String, dynamic> student) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('You tapped on ${student['name']}!')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(title: const Text('Student Information List')),
        body: ListView.builder(
          itemCount: students.length,
          itemBuilder: (context, index) {
            final stud = students[index];
            return Card(
              margin: const EdgeInsets.all(8),
              child: ListTile(
                leading: const Icon(Icons.person),
                title: Text(stud['name'] as String),
                subtitle: Text('Grade: ${stud['grade']}'),
                trailing: ElevatedButton(
                  onPressed: () => onMessagePressed(context, stud['name'] as String),
                  child: const Text('Message'),
                ),
                onTap: () => onStudentTapped(context, stud),
              ),
            );
          },
        ),
      ),
    );
  }
}
