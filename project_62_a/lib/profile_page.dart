import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_62_a/HomePage.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blueGrey,
        title: const Text("Profile Page"),
        actions: [
          IconButton(
            icon: const Icon(Icons.home),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const HomePage()),
              );
            },
          )
        ],
      ),

      body: Center(
        child: Card(
          elevation: 10,
          shadowColor: Colors.deepPurpleAccent,
          color: const Color.fromARGB(255, 225, 200, 255),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(
              color: Color.fromARGB(255, 130, 70, 255),
              width: 2,
            ),
          ),
          child: SizedBox(
            height: 180,
            width: 300,
            child: Center(
              child: Text(
                "Welcome to My Page",
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: Color.fromARGB(255, 55, 0, 145),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
