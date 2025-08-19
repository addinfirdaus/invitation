import 'package:flutter/material.dart';

class InvitationPage extends StatelessWidget {
  final String guestName;

  const InvitationPage({super.key, required this.guestName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Undangan Pernikahan"),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              "Undangan Pernikahan",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),
            Text(
              "Kami dengan bahagia mengundang Anda,",
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 8),
            Text(
              guestName,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w600, color: Colors.blueAccent),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 24),

            // Nama pengantin
            Text(
              "Aan & Anisa Zahra",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16),

            // Tanggal & Waktu
            Text(
              "📅 Sabtu, 28 September 2025\n🕒 10:00 WIB - Selesai",
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),

            // Lokasi
            Text(
              "📍 Gedung Serbaguna Cinta Abadi\nJl. Merpati No. 123, Surabaya",
              style: TextStyle(fontSize: 18),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),

            // Ucapan doa
            Text(
              "\"Dan di antara tanda-tanda (kebesaran)-Nya ialah Dia menciptakan untukmu pasangan-pasangan dari jenismu sendiri, agar kamu cenderung dan merasa tenteram kepadanya, dan Dia menjadikan di antaramu rasa kasih dan sayang.\"\n(QS. Ar-Rum: 21)",
              style: TextStyle(fontSize: 16, fontStyle: FontStyle.italic),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 40),

            // Tombol Lokasi
            ElevatedButton.icon(
              onPressed: () {
                // nanti bisa diarahkan ke Google Maps
              },
              icon: Icon(Icons.map),
              label: Text("Lihat Lokasi"),
            ),
          ],
        ),
      ),
    );
  }
}
