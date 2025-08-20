import 'package:flutter/material.dart';

import 'invitation_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required String guestName});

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
      body: Stack(
        children: [
          // Background gif
          Positioned.fill(
            child: Image.asset(
              'assets/images/background.gif',
              fit: BoxFit.cover,
            ),
          ),
          // Ornamen atas
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              'assets/images/ornamental.png',
              fit: BoxFit.contain,
              height: 120,
            ),
          ),
          // Ornamen bawah
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Image.asset(
              'assets/images/ornamental.png',
              fit: BoxFit.contain,
              height: 120,
            ),
          ),
          // Konten
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "Kepada Yth.",
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  guestName,
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: Colors.black,
                  ),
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
        ],
      ),
    );
  }
}
