import 'package:flutter/material.dart';

class MeditationScreen extends StatelessWidget {
  const MeditationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F4EC),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF8F4EC),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Meditation",
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: const Color(0xFF6D8B74),
                borderRadius: BorderRadius.circular(28),
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      const Text(
                        "Daily Calm",
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        "10 Minute\nMeditation",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 18),

                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF6D8B74),
                        ),
                        onPressed: () {},
                        child: const Text("Start"),
                      ),
                    ],
                  ),

                  const Icon(
                    Icons.spa,
                    size: 70,
                    color: Colors.white,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Popular Sessions",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            meditationTile("Stress Relief", "8 min", Icons.self_improvement),
            meditationTile("Deep Sleep", "12 min", Icons.nightlight_round),
            meditationTile("Morning Focus", "10 min", Icons.wb_sunny_outlined),
            meditationTile("Anxiety Relief", "15 min", Icons.favorite_border),
          ],
        ),
      ),
    );
  }

  Widget meditationTile(String title, String duration, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          )
        ],
      ),

      child: Row(
        children: [

          CircleAvatar(
            radius: 26,
            backgroundColor: const Color(0xFFE7EFE8),
            child: Icon(icon, color: const Color(0xFF6D8B74)),
          ),

          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  duration,
                  style: const TextStyle(color: Colors.black54),
                ),
              ],
            ),
          ),

          // ✅ FIXED PLAY BUTTON (VISIBLE + CLEAN)
          Container(
            decoration: const BoxDecoration(
              color: Color(0xFF6D8B74),
              shape: BoxShape.circle,
            ),
            padding: const EdgeInsets.all(8),
            child: const Icon(
              Icons.play_arrow,
              color: Colors.white,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }
}