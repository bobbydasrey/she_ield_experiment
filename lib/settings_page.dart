import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'register_page.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String selectedLanguage = "English";

  /// 🔥 FIREBASE ME LANGUAGE SAVE
  Future<void> saveLanguage(String langCode) async {
    final uid = FirebaseAuth.instance.currentUser!.uid;

    await FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .set(
      {'language': langCode},
      SetOptions(merge: true),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Settings")),
      body: Column(
        children: [

          // 🌐 LANGUAGE OPTION
          ListTile(
            leading: const Icon(Icons.language),
            title: const Text("App Language"),
            trailing: DropdownButton<String>(
              value: selectedLanguage,
              items: const [
                DropdownMenuItem(value: "English", child: Text("English")),
                DropdownMenuItem(value: "Hindi", child: Text("Hindi")),
              ],
              onChanged: (value) async {
                setState(() {
                  selectedLanguage = value!;
                });

                // 🔥 SAVE TO FIREBASE
                if (value == "Hindi") {
                  await saveLanguage("hi");
                } else {
                  await saveLanguage("en");
                }
              },
            ),
          ),

          const Divider(),

          // 🚪 LOGOUT
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text("Logout"),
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
    );
  }
}




