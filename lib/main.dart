/*
Update: Halaman awal (OpeningPage) berisi nama yang diundang & tombol "Buka Undangan".
Setelah ditekan, navigasi ke HomePage (template undangan utama).
*/

import 'dart:async';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_countdown_timer/flutter_countdown_timer.dart';
import 'package:just_audio/just_audio.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const WeddingInvitationApp());
}

class WeddingInvitationApp extends StatelessWidget {
  const WeddingInvitationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Undangan Pernikahan',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.pink,
        fontFamily: 'Serif',
      ),
      home: const OpeningPage(),
    );
  }
}

// ---------------- Opening Page ----------------
class OpeningPage extends StatelessWidget {
  const OpeningPage({super.key});

  @override
  Widget build(BuildContext context) {
    final params = Uri.base.queryParameters;
    final guestName = params['guest'] ?? "Tamu Undangan";

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/bg.jpg'),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          color: Colors.black.withOpacity(0.4),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  "Kepada Yth.",
                  style: TextStyle(color: Colors.white70, fontSize: 18),
                ),
                const SizedBox(height: 8),
                Text(
                  guestName,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.pink,
                    padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const HomePage()),
                    );
                  },
                  child: const Text(
                    "Buka Undangan",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------- HomePage (Undangan Utama) ----------------
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final String bride = 'Ayu';
  final String groom = 'Budi';
  final DateTime eventDate = DateTime(2025, 8, 20, 9, 0);
  final List<String> gallery = [
    'assets/photo1.jpg',
    'assets/photo2.jpg',
    'assets/photo3.jpg',
  ];

  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _messageCtrl = TextEditingController();
  String _attendance = 'Hadir';

  final AudioPlayer _player = AudioPlayer();
  bool _playing = false;

  String? guestName;

  @override
  void initState() {
    super.initState();
    final params = Uri.base.queryParameters;
    if (params.containsKey('guest')) {
      guestName = params['guest'];
    }
    _initAudio();
  }

  Future<void> _initAudio() async {
    try {
      await _player.setAsset('assets/music.mp3');
      _player.setLoopMode(LoopMode.all);
    } catch (e) {}
  }

  @override
  void dispose() {
    _player.dispose();
    _nameCtrl.dispose();
    _messageCtrl.dispose();
    super.dispose();
  }

  void _toggleMusic() async {
    if (_playing) {
      await _player.pause();
    } else {
      await _player.play();
    }
    setState(() => _playing = !_playing);
  }

  void _openMap() async {
    final lat = -6.200000;
    final lng = 106.816666;
    final url = Uri.parse('https://www.google.com/maps/search/?api=1&query=$lat,$lng');
    if (await canLaunchUrl(url)) {
      await launchUrl(url);
    }
  }

  void _submitRsvp() {
    final name = _nameCtrl.text.trim();
    final message = _messageCtrl.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Silakan isi nama Anda.')),
      );
      return;
    }
    print('RSVP -> name: $name, attendance: $_attendance, message: $message');
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Terima kasih!'),
        content: const Text('Konfirmasi Anda telah tercatat.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Tutup'),
          ),
        ],
      ),
    );
    _nameCtrl.clear();
    _messageCtrl.clear();
    setState(() => _attendance = 'Hadir');
  }

  @override
  Widget build(BuildContext context) {
    final title = '$bride & $groom';
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: Colors.pink,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Hero Section + Countdown
            Stack(
              children: [
                SizedBox(
                  height: 400,
                  width: double.infinity,
                  child: Image.asset('assets/bg.jpg', fit: BoxFit.cover),
                ),
                Container(height: 400, color: Colors.black.withOpacity(0.35)),
                Center(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 100),
                    child: Column(
                      children: [
                        Text(title,
                            style: TextStyle(
                                fontFamily: 'GreatVibes',
                                fontSize: screenWidth < 600 ? 42 : 64,
                                color: Colors.white)),
                        const SizedBox(height: 12),
                        Text(_formatDate(eventDate),
                            style: const TextStyle(color: Colors.white70)),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: 250,
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: CountdownTimer(
                                endTime: eventDate.millisecondsSinceEpoch,
                                widgetBuilder: (_, time) {
                                  if (time == null) return const Text('Hari H tiba!');
                                  return Text('${time.days ?? 0}h ${time.hours ?? 0}j ${time.min ?? 0}m ${time.sec ?? 0}d');
                                },
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: _toggleMusic,
                          icon: Icon(_playing ? Icons.music_off : Icons.music_note),
                          label: Text(_playing ? 'Stop Musik' : 'Putar Musik'),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // Details, Gallery, RSVP, Footer (sama seperti sebelumnya)
            // ... (gunakan kode dari template sebelumnya untuk isi detail)
          ],
        ),
      ),
    );
  }
}

String _formatDate(DateTime dt) {
  final months = [
    '', 'Januari', 'Februari', 'Maret', 'April', 'Mei', 'Juni', 'Juli', 'Agustus', 'September', 'Oktober', 'November', 'Desember'
  ];
  return '${dt.day} ${months[dt.month]} ${dt.year} • ${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')} WIB';
}
