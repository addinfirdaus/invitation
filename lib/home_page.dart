import 'package:flutter/material.dart';
import 'invitation_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String guestName = "Tamu Undangan";

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Ambil query param dari URL (khusus Flutter Web)
    final uri = Uri.base;
    final name = uri.queryParameters['name'];
    if (name != null && name.isNotEmpty) {
      setState(() {
        guestName = name;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.pink[50],
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Kepada Yth.",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 8),
            Text(
              guestName,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.pink,
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => InvitationPage(guestName: guestName),
                  ),
                );
              },
              child: const Text("Buka Undangan"),
            ),
          ],
        ),
      ),
    );
  }
}
