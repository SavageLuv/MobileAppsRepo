import 'package:flutter/material.dart';

void main() {
  runApp(StudentInfoApp());
}

class StudentInfoApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Info Manager',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: StudentHomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class StudentHomePage extends StatefulWidget {
  @override
  _StudentHomePageState createState() => _StudentHomePageState();
}

class _StudentHomePageState extends State<StudentHomePage> {
  int studentCount = 0;
  final _formKey = GlobalKey<FormState>();
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController passwordCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Student Info Manager")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // (a) Welcome Dashboard
            Text(
              "Kelvin Kumi\nBSc. Information Technology\nUENsR",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                fontFamily: 'Roboto',
              ),
            ),
            SizedBox(height: 20),

            // (b) Interactive Notification
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      "Hello, Kelvin! Welcome to the Student Info Manager.",
                    ),
                  ),
                );
              },
              child: Text("Show Alert"),
            ),
            SizedBox(height: 20),

            // (c) Student Counter
            Text(
              "Enrolled Students: $studentCount",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      studentCount++;
                    });
                  },
                  icon: Icon(Icons.add, color: Colors.green, size: 30),
                ),
                IconButton(
                  onPressed: () {
                    if (studentCount > 0) {
                      setState(() {
                        studentCount--;
                      });
                    }
                  },
                  icon: Icon(Icons.remove, color: Colors.red, size: 30),
                ),
              ],
            ),
            SizedBox(height: 20),

            // (d) Student Login Form
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: emailCtrl,
                    decoration: InputDecoration(labelText: "Email"),
                    validator: (value) {
                      if (value == null || !value.contains('@')) {
                        return "Enter a valid email address";
                      }
                      return null;
                    },
                  ),
                  TextFormField(
                    controller: passwordCtrl,
                    decoration: InputDecoration(labelText: "Password"),
                    obscureText: true,
                    validator: (value) {
                      if (value == null || value.length < 6) {
                        return "Password must be at least 6 characters";
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () {
                      if (_formKey.currentState!.validate()) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("Login Successful!")),
                        );
                      }
                    },
                    child: Text("Login"),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),

            // (e) Profile Picture
            ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: Image.network(
                "https://upload.wikimedia.org/wikipedia/commons/2/28/Drake_July_2016.jpg",
                width: 120,
                height: 120,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.error,
                    size: 50,
                    color: Colors.red,
                  ); // fallback if image fails
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
