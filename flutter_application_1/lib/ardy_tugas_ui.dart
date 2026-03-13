import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profil Mahasiswa',
      home: ProfilMahasiswa(),
    );
  }
}

class ProfilMahasiswa extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Kartu Profil Mahasiswa"), centerTitle: true),

      body: Center(
        child: Card(
          elevation: 10,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          margin: EdgeInsets.all(20),

          child: Padding(
            padding: EdgeInsets.all(20),

            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Foto Profil
                CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(
                    "https://i.pravatar.cc/150?img=3",
                  ),
                ),

                SizedBox(height: 15),

                // Nama
                Text(
                  "ARDY",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),

                // Jurusan
                Text(
                  "Teknik Informatika",
                  style: TextStyle(fontSize: 16, color: Colors.grey[700]),
                ),

                SizedBox(height: 10),

                // NPM
                Text("NPM: 20241220044", style: TextStyle(fontSize: 14)),

                SizedBox(height: 20),

                // Tombol
                ElevatedButton(
                  onPressed: () {
                    print("Profil diklik");
                  },
                  child: Text("Lihat Profil"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
