import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../register_page.dart';
import '../settings_page.dart';
import '../main.dart'; // 🔥 languageController import

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final isHindi = languageController.locale.languageCode == 'hi';

    return Scaffold(

      // ☰ APP BAR
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
      ),



      // ☰ DRAWER
      drawer: Drawer(
        child: Column(
          children: [
            UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Colors.green),
              accountName: const Text("SHE-IELD"),
              accountEmail: Text(
                isHindi
                    ? "आपकी सुरक्षा, हमारी प्राथमिकता"
                    : "Your Safety, Our Priority",
              ),
              currentAccountPicture: const CircleAvatar(
                backgroundColor: Colors.white,
                child: Icon(Icons.shield, color: Colors.green, size: 32),
              ),
            ),

            // 🌐 LANGUAGE SWITCH (DIRECT)
            ListTile(
              leading: const Icon(Icons.language),
              title: Text(isHindi ? "भाषा बदलें" : "Change Language"),
            ),

            RadioListTile(
              title: const Text("English"),
              value: 'en',
              groupValue: languageController.locale.languageCode,
              onChanged: (_) {
                languageController.setEnglish();
              },
            ),

            RadioListTile(
              title: const Text("हिंदी"),
              value: 'hi',
              groupValue: languageController.locale.languageCode,
              onChanged: (_) {
                languageController.setHindi();
              },
            ),

            const Divider(),

            // ⚙️ SETTINGS PAGE (OPTIONAL)
            ListTile(
              leading: const Icon(Icons.settings),
              title: Text(isHindi ? "सेटिंग्स" : "Settings"),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const SettingsPage(),
                  ),
                );
              },
            ),

            const Divider(),

            // 🚪 LOGOUT
            ListTile(
              leading: const Icon(Icons.logout),
              title: Text(isHindi ? "लॉग आउट" : "Logout"),
              onTap: () async {
                await FirebaseAuth.instance.signOut();
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const RegisterPage(),
                  ),
                      (route) => false,
                );
              },
            ),
          ],
        ),
      ),

      // 🌿 BACKGROUND IMAGE
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/dashboard_bg.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 20),

              const Text(
                "SHE-IELD",
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),

              Text(
                isHindi
                    ? "आपकी सुरक्षा, हमारी प्राथमिकता"
                    : "Your Safety, Our Priority",
                style: const TextStyle(color: Colors.white70),
              ),

              const SizedBox(height: 40),

              // 🔴 SOS BUTTON
              GestureDetector(
                onTap: () => _showSOSDialog(context, isHindi),
                child: Container(
                  height: 170,
                  width: 170,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.red,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.redAccent.withOpacity(0.6),
                        blurRadius: 25,
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Text(
                      "SOS",
                      style: TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 40),

              Expanded(
                child: Container(
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.85),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: GridView.count(
                    crossAxisCount: 3,
                    mainAxisSpacing: 20,
                    crossAxisSpacing: 20,
                    padding: const EdgeInsets.only(bottom: 24),
                    children: const [
                      DashboardOption(icon: Icons.people, label: "Close Contact"),
                      DashboardOption(icon: Icons.call, label: "Fake Call"),
                      DashboardOption(icon: Icons.location_on, label: "Share Location"),
                      DashboardOption(icon: Icons.mic, label: "Audio Record"),
                      DashboardOption(icon: Icons.camera_alt, label: "Click Picture"),
                      DashboardOption(icon: Icons.track_changes, label: "Track Location"),

                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static void _showSOSDialog(BuildContext context, bool isHindi) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(isHindi ? "🚨 SOS सक्रिय" : "🚨 SOS Activated"),
        content: Text(
          isHindi
              ? "• संपर्कों को सूचित किया गया\n• लोकेशन साझा की गई\n• पुलिस कॉल\n• ऑडियो रिकॉर्डिंग"
              : "• Trusted contacts alerted\n• Location shared\n• Police call initiated\n• Audio recording started",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }
}

class DashboardOption extends StatelessWidget {
  final IconData icon;
  final String label;

  const DashboardOption({
    super.key,
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CircleAvatar(
          radius: 28,
          backgroundColor: Colors.green.shade100,
          child: Icon(icon, size: 28, color: Colors.green),
        ),
        const SizedBox(height: 8),
        Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}





