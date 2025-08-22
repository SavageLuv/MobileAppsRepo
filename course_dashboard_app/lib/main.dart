import 'package:flutter/material.dart';

void main() {
  runApp(CourseDashboardApp());
}

class CourseDashboardApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Course Dashboard',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: DashboardPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class DashboardPage extends StatefulWidget {
  @override
  _DashboardPageState createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;
  double _buttonSize = 60;
  String selectedCategory = "None";

  List<Map<String, String>> courses = [
    {"name": "Mobile App Dev", "instructor": "Mr. Smith"},
    {"name": "Database Systems", "instructor": "Dr. Brown"},
    {"name": "Networking", "instructor": "Prof. Lee"},
    {"name": "Cyber Security", "instructor": "Dr. Adams"},
    {"name": "AI & ML", "instructor": "Dr. Johnson"},
  ];

  void _onTabTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  Widget _getBody() {
    if (_selectedIndex == 0) {
      return Center(child: Text("Home", style: TextStyle(fontSize: 22)));
    } else if (_selectedIndex == 1) {
      return ListView.builder(
        itemCount: courses.length,
        itemBuilder: (context, index) {
          return ListTile(
            leading: Icon(Icons.book, color: Colors.blue),
            title: Text(courses[index]["name"]!),
            subtitle: Text("Instructor: ${courses[index]["instructor"]}"),
          );
        },
      );
    } else {
      return Center(child: Text("Profile", style: TextStyle(fontSize: 22)));
    }
  }

  void _showExitDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("Confirm Logout"),
        content: Text("Are you sure you want to exit the app?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("No"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text("Yes"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Course Dashboard"),
        actions: [
          IconButton(onPressed: _showExitDialog, icon: Icon(Icons.logout)),
        ],
      ),
      body: Column(
        children: [
          Expanded(child: _getBody()),

          // (d) Animated Action Button
          AnimatedContainer(
            duration: Duration(milliseconds: 300),
            width: _buttonSize,
            height: _buttonSize,
            child: ElevatedButton(
              onPressed: () {
                setState(() {
                  _buttonSize = _buttonSize == 60 ? 100 : 60;
                });
              },
              child: Icon(Icons.add, size: 30),
              style: ElevatedButton.styleFrom(shape: CircleBorder()),
            ),
          ),

          SizedBox(height: 20),

          // (e) Course Selection Dropdown
          DropdownButton<String>(
            value: selectedCategory == "None" ? null : selectedCategory,
            hint: Text("Select Course Category"),
            items: ["Science", "Arts", "Technology"]
                .map((cat) => DropdownMenuItem(value: cat, child: Text(cat)))
                .toList(),
            onChanged: (value) {
              setState(() {
                selectedCategory = value!;
              });
            },
          ),
          SizedBox(height: 10),
          Text("Selected Category: $selectedCategory"),
          SizedBox(height: 20),
        ],
      ),

      // (b) Bottom Navigation Tabs
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onTabTapped,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.menu_book),
            label: "Courses",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
