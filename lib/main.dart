import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mario Kart Sounds',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.redAccent),
        scaffoldBackgroundColor: Colors.transparent,
      ),
      home: const MyHomePage(title: 'Mario Kart Sounds'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  final String title;
  const MyHomePage({Key? key, required this.title}) : super(key: key);

  @override
  State<MyHomePage> createState() => _MyHomePageState();
} 

class _MyHomePageState extends State<MyHomePage> {
  final AudioPlayer _audioPlayer = AudioPlayer();

  // Personajes con su nombre, archivo de audio y color
  final List<Map<String, dynamic>> marioKartSounds = [
    {'label': 'Mario', 'file': 'mario.mp3', 'color': Colors.red, 'icon': Icons.sports_motorsports},
    {'label': 'Luigi', 'file': 'luigui.wav', 'color': Colors.green, 'icon': Icons.directions_bike},
    {'label': 'Peach', 'file': 'peach.wav', 'color': Colors.pink, 'icon': Icons.star},
    {'label': 'Yoshi', 'file': 'yosi.wav', 'color': Colors.lightGreen, 'icon': Icons.emoji_nature},
    {'label': 'Bowser', 'file': 'bowser02.wav', 'color': Colors.deepOrange, 'icon': Icons.fireplace},
  ];

  void _playSound(String fileName) async {
    await _audioPlayer.stop();
    await _audioPlayer.play(AssetSource('audio/$fileName'));
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final columns = width > 700 ? 3 : (width > 420 ? 2 : 1);

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFFFF0000), // rojo Mario
              Color(0xFF00FF00), // verde Luigi
              Color(0xFF0000FF), // azul
              Color(0xFFFFFF00), // amarillo
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Encabezado Mario Kart
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Mario Kart Sounds',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.w900,
                          shadows: [
                            Shadow(
                              color: Colors.black87,
                              offset: Offset(2, 2),
                              blurRadius: 4,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const Icon(Icons.settings, color: Colors.white70, size: 28),
                  ],
                ),
                const SizedBox(height: 16),
                const Text(
                  'Elige tu personaje y escucha su voz',
                  style: TextStyle(color: Colors.white70, fontSize: 18),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 24),

                // Grid de botones Mario Kart
                Expanded(
                  child: GridView.count(
                    crossAxisCount: columns,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.2,
                    physics: const BouncingScrollPhysics(),
                    children: marioKartSounds.map((sound) {
                      return ElevatedButton(
                        onPressed: () => _playSound(sound['file']),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: sound['color'],
                          elevation: 10,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25),
                          ),
                          padding: const EdgeInsets.all(16),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(sound['icon'], color: Colors.white, size: 40),
                            const SizedBox(height: 12),
                            Text(
                              sound['label'],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            )
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
