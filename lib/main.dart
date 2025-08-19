/*
Flutter Web - Wedding Invitation Template
File: wedding_invitation_template.dart

Instructions:
1. Add these dependencies to your pubspec.yaml:

dependencies:
  flutter:
    sdk: flutter
  carousel_slider: ^4.2.0
  flutter_countdown_timer: ^4.1.0
  url_launcher: ^6.1.7
  just_audio: ^0.9.33

2. Add assets (images & font) to pubspec.yaml under flutter -> assets:
  - assets/bg.jpg
  - assets/photo1.jpg
  - assets/photo2.jpg
  - assets/photo3.jpg
  - assets/music.mp3

3. Run app with: flutter run -d chrome
   Build for web: flutter build web

This is a single-file example. Customize names, images, and the eventDate.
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
      home: const HomePage(),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Customize these
  final String bride = 'Ayu';
  final String groom = 'Budi';
  final DateTime eventDate = DateTime(2025, 8, 20, 9, 0); // YYYY, M, D, H, Min
  final List<String> gallery = [
    'assets/photo1.jpg',
    'assets/photo2.jpg',
    'assets/photo3.jpg',
  ];

  // RSVP form controllers
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _messageCtrl = TextEditingController();
  String _attendance = 'Hadir';

  // Audio player
  final AudioPlayer _player = AudioPlayer();
  bool _playing = false;

  // Guest param from URL
  String? guestName;

  @override
  void initState() {
    super.initState();
    // Read guest param if provided in URL: ?guest=Andi
    final params = Uri.base.queryParameters;
    if (params.containsKey('guest')) {
      guestName = params['guest'];
    }

    // load audio (optional)
    _initAudio();
  }

  Future<void> _initAudio() async {
    try {
      // If you host music.mp3 in assets, use AudioSource.asset after adding asset to pubspec
      await _player.setAsset('assets/music.mp3');
      _player.setLoopMode(LoopMode.all);
    } catch (e) {
      // ignore
    }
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
    // Example location (replace with actual coords)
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

    // TODO: send data to backend / Google Sheet / Google Form
    // For demo we'll just show a dialog and print to console
    print('RSVP -> name: $name, attendance: $_attendance, message: $message');

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Terima kasih!'),
        content: const Text('Konfirmasi Anda telah tercatat.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Tutup')),
        ],
      ),
    );

    // reset form
    _nameCtrl.clear();
    _messageCtrl.clear();
    setState(() => _attendance = 'Hadir');
  }

  @override
  Widget build(BuildContext context) {
    final title = '$bride & $groom';
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Hero section
            Stack(
              children: [
                SizedBox(
                  height: 520,
                  width: double.infinity,
                  child: Image.asset(
                    'assets/bg.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
                Container(
                  height: 520,
                  color: Colors.black.withOpacity(0.35),
                ),
                SizedBox(
                  height: 520,
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'Undangan Pernikahan',
                            style: TextStyle(
                                color: Colors.white.withOpacity(0.95),
                                fontSize: screenWidth < 600 ? 22 : 28),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            title,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: screenWidth < 600 ? 42 : 64,
                              fontFamily: 'GreatVibes',
                              color: Colors.white,
                              shadows: [
                                Shadow(
                                  blurRadius: 8,
                                  color: Colors.black45,
                                  offset: Offset(0, 3),
                                )
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            '${_formatDate(eventDate)}',
                            style: const TextStyle(color: Colors.white70),
                          ),
                          const SizedBox(height: 20),

                          // Guest personalized
                          if (guestName != null) ...[
                            Text(
                              'Kepada Yth. $guestName',
                              style: const TextStyle(
                                  color: Colors.white70, fontSize: 16),
                            ),
                            const SizedBox(height: 12),
                          ],

                          // Countdown
                          SizedBox(
                            width: 300,
                            child: Card(
                              color: Colors.white.withOpacity(0.9),
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: Column(
                                  children: [
                                    const Text('Menuju Hari H', style: TextStyle(fontWeight: FontWeight.bold)),
                                    const SizedBox(height: 8),
                                    CountdownTimer(
                                      endTime: eventDate.millisecondsSinceEpoch,
                                      widgetBuilder: (_, time) {
                                        if (time == null) {
                                          return const Text('Sudah dimulai');
                                        }
                                        return Text('${time.days ?? 0}d ${time.hours ?? 0}h ${time.min ?? 0}m ${time.sec ?? 0}s');
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Music control
                          ElevatedButton.icon(
                            onPressed: _toggleMusic,
                            icon: Icon(_playing ? Icons.music_off : Icons.music_note),
                            label: Text(_playing ? 'Stop Musik' : 'Putar Musik'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Story section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Cerita Kami', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  const Text(
                      'Dari pertemuan sederhana hingga tanggal yang telah ditetapkan, kami ingin berbagi kebahagiaan dengan Anda.'
                          ' Terima kasih atas doa dan dukungan.'
                  ),
                ],
              ),
            ),

            // Details & Map
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Detail Acara', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        const Text('Akad: 09.00 WIB - Masjid Agung'),
                        const Text('Resepsi: 11.00 WIB - Gedung Serbaguna'),
                        const SizedBox(height: 12),
                        ElevatedButton.icon(
                          onPressed: _openMap,
                          icon: const Icon(Icons.map),
                          label: const Text('Buka Lokasi di Maps'),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 20),

                  // Gallery
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('Galeri', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        CarouselSlider(
                          items: gallery.map((p) => ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.asset(p, fit: BoxFit.cover, width: double.infinity),
                          )).toList(),
                          options: CarouselOptions(
                            height: 200,
                            enlargeCenterPage: true,
                            autoPlay: true,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // RSVP form
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12),
              child: Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Konfirmasi Kehadiran (RSVP)', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _nameCtrl,
                        decoration: const InputDecoration(labelText: 'Nama'),
                      ),
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        value: _attendance,
                        items: const [
                          DropdownMenuItem(value: 'Hadir', child: Text('Hadir')),
                          DropdownMenuItem(value: 'Tidak Hadir', child: Text('Tidak Hadir')),
                        ],
                        onChanged: (v) => setState(() => _attendance = v ?? 'Hadir'),
                        decoration: const InputDecoration(labelText: 'Kehadiran'),
                      ),
                      const SizedBox(height: 8),
                      TextField(
                        controller: _messageCtrl,
                        decoration: const InputDecoration(labelText: 'Pesan / Doa (opsional)'),
                        maxLines: 3,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          ElevatedButton(
                            onPressed: _submitRsvp,
                            child: const Text('Kirim'),
                          ),
                          const SizedBox(width: 12),
                          TextButton(
                            onPressed: () {
                              // Open email prefilled (alternative to backend)
                              final subject = Uri.encodeComponent('Konfirmasi Kehadiran - $title');
                              final body = Uri.encodeComponent('Nama: \nKehadiran: \nPesan: ');
                              launchUrl(Uri.parse('mailto:youremail@example.com?subject=$subject&body=$body'));
                            },
                            child: const Text('Kirim via Email'),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 40),

            // Footer
            Container(
              color: Colors.grey.shade100,
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 24),
              child: Column(
                children: [
                  Text('Terima kasih atas doa dan kehadiran Anda', style: TextStyle(color: Colors.grey.shade700)),
                  const SizedBox(height: 8),
                  Text('$bride & $groom', style: const TextStyle(fontWeight: FontWeight.bold)),
                ],
              ),
            ),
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
