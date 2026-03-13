import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// Root App
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: ProfilePage());
  }
}

// Halaman Profile
class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color.fromARGB(255, 22, 211, 192),
              const Color.fromARGB(255, 56, 2, 85),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Foto Profil
                CircleAvatar(
                  radius: 60,
                  backgroundImage: NetworkImage("https://i.pravatar.cc/300"),
                ),

                SizedBox(height: 20),

                // Nama
                Text(
                  "Ardy",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                SizedBox(height: 8),

                // Deskripsi
                Text(
                  "Mahasiswa Teknik Informatika",
                  style: TextStyle(fontSize: 16, color: Colors.white70),
                ),

                Text(
                  "NPM : 20241220044",
                  style: TextStyle(fontSize: 16, color: Colors.white70),
                ),

                SizedBox(height: 30),

                // Card Informasi
                Card(
                  margin: EdgeInsets.symmetric(horizontal: 30),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 10,
                  child: Padding(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      children: [
                        ListTile(
                          leading: Icon(Icons.email, color: Colors.blue),
                          title: Text("ardyaliansah@gmail.com"),
                        ),

                        Divider(),

                        ListTile(
                          leading: Icon(Icons.phone, color: Colors.green),
                          title: Text("081775028357"),
                        ),
                      ],
                    ),
                  ),
                ),

                SizedBox(height: 30),

                // Tombol
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    ScaffoldMessenger.of(
                      context,
                    ).showSnackBar(SnackBar(content: Text("Halo Ardy! 👋")));
                  },
                  child: Text("Follow", style: TextStyle(fontSize: 16)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
