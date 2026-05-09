import 'package:flutter/material.dart';
import 'form_page.dart';
import 'list_page.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),

              // Header
              Row(
                children: [
                  Container(
                    width: 48, height: 48,
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                      ),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(Icons.rocket_launch_rounded,
                        color: Colors.white, size: 24),
                  ),
                  const SizedBox(width: 14),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Syafa App',
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          )),
                      Text('Navigasi · Input · API',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.5),
                            fontSize: 13,
                          )),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 36),

              // GestureDetector Card
              GestureDetector(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: const Text('GestureDetector onTap! 👆'),
                    backgroundColor: const Color(0xFF6366F1),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ));
                },
                onLongPress: () {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                    content: const Text('GestureDetector onLongPress! ✊'),
                    backgroundColor: const Color(0xFF10B981),
                    behavior: SnackBarBehavior.floating,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ));
                },
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF1E1B4B), Color(0xFF312E81)],
                    ),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                        color: const Color(0xFF6366F1).withOpacity(0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        const Icon(Icons.touch_app_rounded,
                            color: Color(0xFF818CF8), size: 18),
                        const SizedBox(width: 6),
                        Text('GestureDetector Card',
                            style: TextStyle(
                                color: Colors.white.withOpacity(0.6),
                                fontSize: 12)),
                      ]),
                      const SizedBox(height: 12),
                      const Text('Selamat Datang! 👋',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      Text('Tap untuk onTap, tahan untuk onLongPress.',
                          style: TextStyle(
                              color: Colors.white.withOpacity(0.65),
                              fontSize: 14)),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 28),

              // Label Menu
              Text('MENU NAVIGASI',
                  style: TextStyle(
                      color: Colors.white.withOpacity(0.4),
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2)),
              const SizedBox(height: 14),

              // Menu Form
              _menuCard(context,
                  icon: Icons.article_rounded,
                  color: const Color(0xFF6366F1),
                  title: 'Form Input',
                  subtitle: 'Tambah user baru dengan validasi',
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const FormPage()))),
              const SizedBox(height: 12),

              // Menu List
              _menuCard(context,
                  icon: Icons.people_rounded,
                  color: const Color(0xFF10B981),
                  title: 'Daftar User',
                  subtitle: 'Lihat data dari MockAPI',
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const ListPage()))),
              const SizedBox(height: 12),

              // Menu Detail
              _menuCard(context,
                  icon: Icons.info_rounded,
                  color: const Color(0xFFF59E0B),
                  title: 'Detail Halaman',
                  subtitle: 'Navigasi dengan passing data',
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const DetailPage(
                                nama: 'Syafa',
                                email: 'syafa@email.com',
                                dari: 'Halaman Utama',
                              )))),

              const SizedBox(height: 28),

              // Label Button
              Text('JENIS BUTTON',
                  style: TextStyle(
                      color: Colors.white.withOpacity(0.4),
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 2)),
              const SizedBox(height: 14),

              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [

                    // ElevatedButton
                    ElevatedButton.icon(
                      onPressed: () => ScaffoldMessenger.of(context)
                          .showSnackBar(const SnackBar(
                              content: Text('ElevatedButton ditekan!'))),
                      icon: const Icon(Icons.ads_click),
                      label: const Text('ElevatedButton (Primary)'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6366F1),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    const SizedBox(height: 10),

                    // OutlinedButton
                    OutlinedButton.icon(
                      onPressed: () => ScaffoldMessenger.of(context)
                          .showSnackBar(const SnackBar(
                              content: Text('OutlinedButton ditekan!'))),
                      icon: const Icon(Icons.border_outer),
                      label: const Text('OutlinedButton (Secondary)'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFF6366F1),
                        side: const BorderSide(color: Color(0xFF6366F1)),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                    const SizedBox(height: 10),

                    // TextButton + IconButton
                    Row(children: [
                      Expanded(
                        child: TextButton.icon(
                          onPressed: () => ScaffoldMessenger.of(context)
                              .showSnackBar(const SnackBar(
                                  content: Text('TextButton ditekan!'))),
                          icon: const Icon(Icons.text_fields),
                          label: const Text('TextButton'),
                          style: TextButton.styleFrom(
                              foregroundColor: const Color(0xFF94A3B8)),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF0F172A),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: IconButton(
                          onPressed: () => ScaffoldMessenger.of(context)
                              .showSnackBar(const SnackBar(
                                  content: Text('IconButton ❤️ ditekan!'))),
                          icon: const Icon(Icons.favorite_rounded,
                              color: Color(0xFFEF4444)),
                        ),
                      ),
                    ]),
                  ],
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _menuCard(BuildContext context,
      {required IconData icon,
      required Color color,
      required String title,
      required String subtitle,
      required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(16),
        ),
        child: Row(children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 15)),
                const SizedBox(height: 3),
                Text(subtitle,
                    style: TextStyle(
                        color: Colors.white.withOpacity(0.45),
                        fontSize: 13)),
              ],
            ),
          ),
          Icon(Icons.arrow_forward_ios_rounded,
              color: Colors.white.withOpacity(0.25), size: 14),
        ]),
      ),
    );
  }
}