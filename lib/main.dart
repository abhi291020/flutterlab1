import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Hospital Facilities App',
      home: Scaffold(
        appBar: AppBar(
          title: Center(
            child: Text(
              'Welcome to CityCare Hospital',
              style: TextStyle(color: Colors.blue),
            ),
          ),
          backgroundColor: Colors.black,
        ),
        body: SingleChildScrollView(
          child: Container(
            padding: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // ✅ Top Hospital Image
                Image.network(
                  "https://th.bing.com/th/id/OIP.yuCR2M7zNBai_oZHpF7nJAHaD4?r=0&o=7rm=3&rs=1&pid=ImgDetMain&o=7&rm=3",
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                SizedBox(height: 20),

                Text(
                  'Hello Patient!',
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Icon(Icons.local_hospital, color: Colors.blue, size: 40),
                SizedBox(height: 5),
                Icon(Icons.call, color: Colors.green, size: 30),
                SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () {},
                  child: Text('Book Appointment'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  decoration: InputDecoration(
                    hintText: "Search doctors, facilities...",
                    prefixIcon: Icon(Icons.search),
                    border: OutlineInputBorder(),
                  ),
                ),
                SizedBox(height: 20),
                Text(
                  "Hospital Facilities",
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.deepPurple,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),

                // Facility Tile 1
                ListTile(
                  leading: Icon(Icons.emergency, color: Colors.red, size: 40),
                  title: Text("24/7 Emergency Care"),
                  subtitle: Text("Immediate medical support available anytime."),
                ),
                Divider(),

                // Facility Tile 2
                ListTile(
                  leading: Icon(Icons.local_pharmacy, color: Colors.green, size: 40),
                  title: Text("Pharmacy"),
                  subtitle: Text("Well-stocked pharmacy inside the hospital."),
                ),
                Divider(),

                // Facility Tile 3
                ListTile(
                  leading: Icon(Icons.science, color: Colors.orange, size: 40),
                  title: Text("Diagnostic Labs"),
                  subtitle: Text("Modern equipment for accurate diagnosis."),
                ),
                Divider(),

                // Facility Tile 4
                ListTile(
                  leading: Icon(Icons.hotel, color: Colors.blue, size: 40),
                  title: Text("In-Patient Wards"),
                  subtitle: Text("Clean and safe hospital rooms for patients."),
                ),
                Divider(),

                // Promotional Area
                SizedBox(height: 10),
                Container(
                  height: 200,
                  width: 400,
                  color: Colors.lightGreenAccent,
                  child: Center(
                    child: Text(
                      "Get Your Health Checkup Package at 20% Off!",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.black,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
