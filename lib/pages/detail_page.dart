import 'package:flutter/material.dart';

class DetailPage extends StatelessWidget {
  final String nama;
  final String email;
  final String dari;
  final String? userId;
  final String? avatarUrl;

  const DetailPage({
    super.key,
    required this.nama,
    required this.email,
    required this.dari,
    this.userId,
    this.avatarUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
        title: const Text('Detail User',
            style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [

            // Avatar
            Center(
              child: ClipOval(
                child: avatarUrl != null
                    ? Image.network(avatarUrl!,
                        width: 100, height: 100, fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => _defaultAvatar())
                    : _defaultAvatar(),
              ),
            ),
            const SizedBox(height: 24),

            // Info
            _infoCard(icon: Icons.person_rounded, label: 'Nama',
                value: nama, color: const Color(0xFF6366F1)),
            const SizedBox(height: 12),
            _infoCard(icon: Icons.email_rounded, label: 'Email',
                value: email, color: const Color(0xFF10B981)),
            if (userId != null && userId!.isNotEmpty) ...[
              const SizedBox(height: 12),
              _infoCard(icon: Icons.fingerprint_rounded, label: 'User ID',
                  value: userId!, color: const Color(0xFFF59E0B)),
            ],
            const SizedBox(height: 12),
            _infoCard(icon: Icons.navigation_rounded,
                label: 'Dari Halaman', value: dari,
                color: const Color(0xFF8B5CF6)),

            const SizedBox(height: 32),

            // Tombol Kembali
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.arrow_back_rounded),
                label: const Text('Kembali',
                    style: TextStyle(
                        fontWeight: FontWeight.w600, fontSize: 16)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6366F1),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _defaultAvatar() {
    return Container(
      width: 100, height: 100,
      color: const Color(0xFF334155),
      child: const Icon(Icons.person, color: Colors.white54, size: 40),
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(children: [
        Container(
          width: 40, height: 40,
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 18),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(label,
                  style: const TextStyle(
                      color: Colors.white38,
                      fontSize: 11,
                      letterSpacing: 0.5)),
              const SizedBox(height: 3),
              Text(value,
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ]),
    );
  }
}