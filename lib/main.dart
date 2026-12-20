
import 'package:flutter/material.dart';

void main() {
  runApp(const ProfileCardApp());
}

class ProfileCardApp extends StatelessWidget {
  const ProfileCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile Card App',
      theme: ThemeData(
        colorSchemeSeed: Colors.blue,
        useMaterial3: true,
      ),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEAF2FF),

      appBar: AppBar(
        title: const Text(
          'My Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Card(
            elevation: 8,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(25),
            ),

            child: Padding(
              padding: const EdgeInsets.all(25),

              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [

                  // Profile Avatar
                  const CircleAvatar(
                    radius: 60,
                    backgroundColor: Color(0xFF1565C0),
                    child: Icon(
                      Icons.person,
                      size: 75,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Name
                  const Text(
                    'Sanush J',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF172554),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Role
                  const Text(
                    'Cyber Security Student',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),

                  const SizedBox(height: 25),

                  const Divider(),

                  const SizedBox(height: 10),

                  // Email
                  const ContactRow(
                    icon: Icons.email,
                    title: 'Email',
                    value: 'sanush@example.com',
                  ),

                  const SizedBox(height: 15),

                  // Phone
                  const ContactRow(
                    icon: Icons.phone,
                    title: 'Phone',
                    value: '+91 9876543210',
                  ),

                  const SizedBox(height: 15),

                  // Location
                  const ContactRow(
                    icon: Icons.location_on,
                    title: 'Location',
                    value: 'Tamil Nadu, India',
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'Thank you for visiting my profile!',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.blueGrey,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Contact information widget
class ContactRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const ContactRow({
    super.key,
    required this.icon,
    required this.title,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(
          backgroundColor: Colors.blue.shade50,
          child: Icon(icon, color: Colors.blue),
        ),

        const SizedBox(width: 15),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),

              Text(
                value,
                style: const TextStyle(
                  color: Colors.black54,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
