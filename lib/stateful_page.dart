import 'package:flutter/material.dart';

class StatefulPage extends StatefulWidget {
  const StatefulPage({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _StatefulPageState createState() => _StatefulPageState();
}

class _StatefulPageState extends State<StatefulPage> {
  // State 1: counter
  int _counter = 0;

  // State 2: toggle
  bool _isToggled = false;

  // State 3: mood terpilih
  int _selectedMood = -1;

  final List<Map<String, dynamic>> _moods = [
    {'icon': Icons.sentiment_very_satisfied, 'label': 'Senang'},
    {'icon': Icons.sentiment_neutral, 'label': 'Biasa'},
    {'icon': Icons.sentiment_dissatisfied, 'label': 'Sedih'},
  ];

  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      if (_counter > 0) _counter--;
    });
  }

  void _resetCounter() {
    setState(() {
      _counter = 0;
    });
  }

  void _toggleSwitch() {
    setState(() {
      _isToggled = !_isToggled;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF0F5),
      body: Stack(
        children: [
          // Background blobs sesuai tema main.dart
          Positioned(
            top: -50,
            right: -50,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFD4B0E8).withValues(alpha: 0.35),
              ),
            ),
          ),
          Positioned(
            bottom: -60,
            left: -40,
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFF4B8D4).withValues(alpha: 0.28),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              children: [
                // ── AppBar kustom
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Row(
                    children: [
                      // Widget 1: GestureDetector + Container — tombol kembali
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.85),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFB8A0D8).withValues(alpha: 0.25),
                                blurRadius: 10,
                                offset: const Offset(0, 3),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: Color(0xFF7C5C9A),
                            size: 18,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      // Widget 2: Text — judul halaman
                      const Text(
                        'Halaman Stateful',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF4A2050),
                          letterSpacing: 0.3,
                        ),
                      ),
                    ],
                  ),
                ),

                // ── Konten utama — Widget 3: ListView (scrollable)
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    children: [
                      const SizedBox(height: 4),

                      // ── SECTION: Counter
                      _sectionLabel('Counter Interaktif'),
                      const SizedBox(height: 12),

                      // Widget 4: Container — kartu counter
                      Container(
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.88),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: const Color(0xFFD4B0E8).withValues(alpha: 0.5),
                            width: 1.2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFB8A0D8).withValues(alpha: 0.15),
                              blurRadius: 20,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Text(
                              '$_counter',
                              style: const TextStyle(
                                fontSize: 60,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF7C5C9A),
                                height: 1,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'jumlah klik',
                              style: TextStyle(
                                fontSize: 13,
                                color: const Color(0xFF9B6BA0).withValues(alpha: 0.7),
                              ),
                            ),
                            const SizedBox(height: 20),
                            // Widget 5: Row — tombol counter berdampingan
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                _circleButton(
                                  icon: Icons.remove,
                                  color: const Color(0xFFF4B8D4),
                                  onTap: _decrementCounter,
                                ),
                                const SizedBox(width: 16),
                                _circleButton(
                                  icon: Icons.add,
                                  color: const Color(0xFFB8A0D8),
                                  onTap: _incrementCounter,
                                ),
                                const SizedBox(width: 16),
                                _circleButton(
                                  icon: Icons.refresh_rounded,
                                  color: const Color(0xFFB8CCF0),
                                  onTap: _resetCounter,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // ── SECTION: Toggle
                      _sectionLabel('Mode Aktif'),
                      const SizedBox(height: 12),

                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.88),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: const Color(0xFFD4B0E8).withValues(alpha: 0.5),
                            width: 1.2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFB8A0D8).withValues(alpha: 0.15),
                              blurRadius: 20,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      _isToggled ? 'Aktif' : 'Non-Aktif',
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.w700,
                                        color: _isToggled
                                            ? const Color(0xFF7C5C9A)
                                            : const Color(0xFF9B6BA0),
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      _isToggled
                                          ? 'Status sedang berjalan'
                                          : 'Status dinonaktifkan',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: const Color(0xFF9B6BA0).withValues(alpha: 0.7),
                                      ),
                                    ),
                                  ],
                                ),
                                // Widget 6: Switch
                                Switch(
                                  value: _isToggled,
                                  onChanged: (value) => _toggleSwitch(),
                                  activeThumbColor: const Color(0xFF7C5C9A),
                                  activeTrackColor: const Color(0xFFD4B0E8),
                                  inactiveThumbColor: const Color(0xFFD4B0E8),
                                  inactiveTrackColor: const Color(0xFFF0E0F5),
                                ),
                              ],
                            ),
                            const SizedBox(height: 16),
                            // AnimatedContainer — status bar dinamis
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 350),
                              curve: Curves.easeInOut,
                              width: double.infinity,
                              height: 48,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: _isToggled
                                      ? [const Color(0xFFB8A0D8), const Color(0xFF8878C0)]
                                      : [const Color(0xFFF4B8D4), const Color(0xFFE890C0)],
                                ),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Center(
                                child: Text(
                                  _isToggled ? '● Status: ON' : '○ Status: OFF',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // ── SECTION: Mood Selector
                      _sectionLabel('Mood Hari Ini'),
                      const SizedBox(height: 12),

                      Container(
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.88),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: const Color(0xFFD4B0E8).withValues(alpha: 0.5),
                            width: 1.2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFFB8A0D8).withValues(alpha: 0.15),
                              blurRadius: 20,
                              offset: const Offset(0, 6),
                            ),
                          ],
                        ),
                        // Widget 7: Row — pilihan mood sejajar
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: List.generate(_moods.length, (index) {
                            final selected = _selectedMood == index;
                            return GestureDetector(
                              onTap: () => setState(() => _selectedMood = index),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 250),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 12),
                                decoration: BoxDecoration(
                                  color: selected
                                      ? const Color(0xFFD4B0E8).withValues(alpha: 0.4)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: selected
                                        ? const Color(0xFF7C5C9A)
                                        : Colors.transparent,
                                    width: 1.5,
                                  ),
                                ),
                                child: Column(
                                  children: [
                                    // Widget 8: Icon — emoji mood
                                    Icon(
                                      _moods[index]['icon'],
                                      size: 36,
                                      color: selected
                                          ? const Color(0xFF7C5C9A)
                                          : const Color(0xFFB8A0D8),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      _moods[index]['label'],
                                      style: TextStyle(
                                        fontSize: 12,
                                        fontWeight: selected
                                            ? FontWeight.w700
                                            : FontWeight.w400,
                                        color: selected
                                            ? const Color(0xFF4A2050)
                                            : const Color(0xFF9B6BA0),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          }),
                        ),
                      ),

                      const SizedBox(height: 36),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Helper widget: label section
  Widget _sectionLabel(String label) {
    return Text(
      label.toUpperCase(),
      style: TextStyle(
        fontSize: 11,
        fontWeight: FontWeight.w700,
        color: const Color(0xFFD472A8).withValues(alpha: 0.75),
        letterSpacing: 2.0,
      ),
    );
  }

  // Helper widget: tombol lingkaran
  Widget _circleButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 54,
        height: 54,
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.35),
          shape: BoxShape.circle,
          border: Border.all(color: color, width: 1.5),
        ),
        child: Icon(icon, color: const Color(0xFF4A2050), size: 22),
      ),
    );
  }
}