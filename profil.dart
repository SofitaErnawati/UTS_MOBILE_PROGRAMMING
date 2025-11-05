import 'package:flutter/material.dart';

class HalamanProfil extends StatelessWidget {
  const HalamanProfil({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 177, 209, 252),

      //AppBar 
      appBar: AppBar(
        title: const Text(
          "PROFIL MAHASISWA",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 255, 255, 255),
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(235, 90, 115, 162),
        automaticallyImplyLeading: false,
      ),

      //deskripsi
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 10),

            //atur foto 
            const Center(
              child: CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage('assets/images/profil.png'),
              ),
            ),

            const SizedBox(height: 20),

            //profil 
            const Center(
              child: Text(
                "Sofita Ernawati",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF071845),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const Center(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.school, size: 20, color: Color(0xFF071845)),
                  SizedBox(width: 6),
                  Text(
                    "Informatika",
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF071845),
                    ),
                  ),
                  SizedBox(width: 10),
                  Icon(Icons.calendar_month, size: 20, color: Color(0xFF071845)),
                  SizedBox(width: 6),
                  Text(
                    "Semester 5",
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF071845),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            //data mahasiswa
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Row(
                  children: [
                    Icon(Icons.email, color: Color(0xFF071845)),
                    SizedBox(width: 10),
                    Text(
                      "23670002@upgris.ac.id",
                      style: TextStyle(
                        color: Color(0xFF071845),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 15),
                Row(
                  children: [
                    Icon(Icons.badge, color: Color(0xFF071845)),
                    SizedBox(width: 10),
                    Text(
                      "23670002",
                      style: TextStyle(
                        color: Color(0xFF071845),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const Spacer(),

            //tombol ke dashboard
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF071845),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 30,
                    vertical: 12,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                icon: const Icon(Icons.arrow_back),
                label: const Text(
                  "Kembali ke Dashboard",
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

