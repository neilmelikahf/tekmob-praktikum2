import 'package:flutter/material.dart';

class StatelessPage extends StatelessWidget {
  const StatelessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF0F5),
      body: Stack(
        children: [
          Positioned(
            top: -50,
            left: -50,
            child: Container(
              width: 220,
              height: 220,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFF4B8D4).withValues(alpha: 0.38),
              ),
            ),
          ),
          Positioned(
            bottom: -70,
            right: -40,
            child: Container(
              width: 270,
              height: 270,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFD4B0E8).withValues(alpha: 0.30),
              ),
            ),
          ),
          Positioned(
            top: 200,
            right: -60,
            child: Container(
              width: 180,
              height: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: const Color(0xFFB8CCF0).withValues(alpha: 0.25),
              ),
            ),
          ),

          SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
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
                        'Halaman Stateless',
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

                      // ── SECTION: Profil / Hero
                      _sectionLabel('Profil Aplikasi'),
                      const SizedBox(height: 12),

                      // Widget 4: Container — kartu hero dengan ikon dan deskripsi
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24),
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
                            // Hero icon circle
                            Container(
                              width: 90,
                              height: 90,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: const LinearGradient(
                                  colors: [Color(0xFFB8A0D8), Color(0xFF8878C0)],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFFB8A0D8).withValues(alpha: 0.45),
                                    blurRadius: 18,
                                    offset: const Offset(0, 6),
                                  ),
                                ],
                              ),
                              // Widget 5: Icon — ikon utama halaman
                              child: const Icon(
                                Icons.layers_rounded,
                                size: 42,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 16),
                            const Text(
                              'Stateless Widget',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF4A2050),
                                letterSpacing: 0.3,
                              ),
                            ),
                            const SizedBox(height: 8),
                            // Widget 6: Padding + Text — deskripsi
                            Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 8),
                              child: Text(
                                'Halaman ini tidak memiliki state. Tampilan bersifat statis dan tidak berubah meskipun ada interaksi pengguna.',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: const Color(0xFF9B6BA0).withValues(alpha: 0.85),
                                  height: 1.6,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // ── SECTION: Info Widget
                      _sectionLabel('Informasi Widget'),
                      const SizedBox(height: 12),

                      // Widget 7: Row — ikon info berjajar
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
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: const [
                            _InfoIcon(
                              icon: Icons.text_fields_rounded,
                              label: 'Text',
                              color: Color(0xFFF4B8D4),
                            ),
                            _InfoIcon(
                              icon: Icons.widgets_rounded,
                              label: 'Widget',
                              color: Color(0xFFB8A0D8),
                            ),
                            _InfoIcon(
                              icon: Icons.palette_rounded,
                              label: 'Tema',
                              color: Color(0xFFB8CCF0),
                            ),
                            _InfoIcon(
                              icon: Icons.view_module_rounded,
                              label: 'Layout',
                              color: Color(0xFFF4D0B8),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 24),

                      // ── SECTION: Daftar fitur stateless
                      _sectionLabel('Karakteristik'),
                      const SizedBox(height: 12),

                      // Widget 8: Column berisi item daftar statis
                      Container(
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
                          children: const [
                            _FeatureItem(
                              icon: Icons.lock_outline_rounded,
                              title: 'Tidak Ada State',
                              subtitle: 'Tampilan tidak berubah setelah di-render',
                              isLast: false,
                            ),
                            _FeatureItem(
                              icon: Icons.speed_rounded,
                              title: 'Performa Ringan',
                              subtitle: 'Tidak perlu rebuild, lebih efisien',
                              isLast: false,
                            ),
                            _FeatureItem(
                              icon: Icons.code_rounded,
                              title: 'Extends StatelessWidget',
                              subtitle: 'Hanya override method build()',
                              isLast: false,
                            ),
                            _FeatureItem(
                              icon: Icons.check_circle_outline_rounded,
                              title: 'Cocok untuk UI Statis',
                              subtitle: 'Profil, tentang, atau halaman informasi',
                              isLast: true,
                            ),
                          ],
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

  // Helper: label section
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
}

// ── Sub-widget: ikon info dengan label
class _InfoIcon extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _InfoIcon({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.30),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: color, width: 1.5),
          ),
          child: Icon(icon, color: const Color(0xFF4A2050), size: 24),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w600,
            color: const Color(0xFF9B6BA0).withValues(alpha: 0.85),
          ),
        ),
      ],
    );
  }
}

// ── Sub-widget: item daftar karakteristik
class _FeatureItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isLast;

  const _FeatureItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isLast,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFFD4B0E8).withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.check_rounded,
                  color: Color(0xFF7C5C9A),
                  size: 20,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF4A2050),
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 12,
                        color: const Color(0xFF9B6BA0).withValues(alpha: 0.75),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (!isLast)
          Divider(
            height: 1,
            indent: 20,
            endIndent: 20,
            color: const Color(0xFFE8D0F0).withValues(alpha: 0.6),
          ),
      ],
    );
  }
}