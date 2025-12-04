import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project_62_a/profile_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 241, 82, 247),
        foregroundColor: Colors.white,
        title: const Text("HomePage"),
        actions: const [
          Icon(Icons.settings),
          SizedBox(width: 10),
          Icon(Icons.logout),
          SizedBox(width: 10),
        ],
      ),

      drawer: NavigationDrawer(
        children: [
          const DrawerHeader(
            child: UserAccountsDrawerHeader(
              accountName: Text("Name"),
              accountEmail: Text("Email"),
            ),
          ),
          ListTile(
            onTap: () {
              Navigator.pop(context);
            },
            leading: const Icon(Icons.home),
            title: const Text("Home"),
          ),
          ListTile(
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const ProfilePage()),
              );
            },
            leading: const Icon(Icons.person),
            title: const Text("Profile"),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Center(                         // ❤️ This centers everything
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,  // extra centering
            children: [
              const SizedBox(height: 20),

              Text(
                "Hello, Welcome to our project!!",
                style: GoogleFonts.lobster(
                  textStyle: const TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueGrey,
                  foregroundColor: Colors.white,
                  fixedSize: const Size(100, 40),
                ),
                child: const Text("Click"),
              ),

              const SizedBox(height: 20),

              TextButton(
                onPressed: () {},
                style: TextButton.styleFrom(
                  backgroundColor: Colors.brown,
                  foregroundColor: Colors.white,
                  fixedSize: const Size(100, 40),
                ),
                child: const Text("Hello"),
              ),

              const SizedBox(height: 20),

              OutlinedButton(
                onPressed: () {},
                child: const Text("OutlinedButton"),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
