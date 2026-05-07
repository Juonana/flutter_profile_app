import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() => runApp(const ProfileApp());

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text("PROFILE CARD", style: TextStyle(color: Colors.white, letterSpacing: 1.2)),
        centerTitle: true,
        backgroundColor: const Color(0xFF1E293B),
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 50),
              // --- Main Profile Card ---
              Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.topCenter,
                children: [
                  // White Card Container
                  Container(
                    width: 340,
                    padding: const EdgeInsets.only(top: 70, bottom: 20, left: 20, right: 20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        )
                      ],
                    ),
                    child: Column(
                      children: [
                        const Text(
                          "Muhammad Zuhayr Azhar Bin Taufix Azhar",
                          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF1E293B)),
                        ),
                        const SizedBox(height: 8),
                        const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.cake, size: 16, color: Colors.grey),
                            SizedBox(width: 5),
                            Text("May 6, 2003", style: TextStyle(color: Colors.grey)),
                            SizedBox(width: 15),
                            Icon(Icons.location_on, size: 16, color: Colors.grey),
                            SizedBox(width: 5),
                            Text("Selangor", style: TextStyle(color: Colors.grey)),
                          ],
                        ),
                        const Divider(height: 40, thickness: 1),
                        // Contact Icons
                        Column(
                          children: [
                            _buildSocialIcon(Icons.email, "zuhayrazhar037@gmail.com"),
                            const SizedBox(height: 10),
                            _buildSocialIcon(Icons.phone, "+6016-436-8372"),
                            const SizedBox(height: 10),
                            _buildSocialIcon(Icons.warning_rounded, "Valuable Privacy (no social media)"),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Overlapping Profile Picture
                  Positioned(
                    top: -50,
                    child: Container(
                      padding: const EdgeInsets.all(5),
                      decoration: const BoxDecoration(color: Color(0xFF1E293B), shape: BoxShape.circle),
                      child: const CircleAvatar(
                        radius: 50,
                        backgroundColor: Colors.white,
                        backgroundImage: AssetImage('assets/profile.jpg'),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              // --- Bio Card ---
              Container(
                width: 340,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("BIO", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
                    SizedBox(height: 10),
                    Text(
                      "Software Engineer & University Student. Passionate about coding while trying to improve my social skill (Fail) T>T",
                      style: TextStyle(fontSize: 15, fontStyle: FontStyle.italic, color: Color(0xFF475569)),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialIcon(IconData icon, String label) {
    return Row(
      children: [
        CircleAvatar(
          radius: 18,
          backgroundColor: const Color(0xFFF1F5F9),
          child: Icon(icon, size: 18, color: const Color(0xFF1E293B)),
        ),
        const SizedBox(width: 12),
        Text(label, style: const TextStyle(fontSize: 13, color: Colors.grey)),
      ],
    );
  }
}