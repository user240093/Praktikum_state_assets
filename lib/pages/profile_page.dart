import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.0, 0.5, curve: Curves.easeIn)),
    );

    _slideAnimation = Tween<Offset>(begin: const Offset(0.0, 0.2), end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: const Interval(0.5, 1.0, curve: Curves.fastOutSlowIn)),
    );

    _controller.forward(); 
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      body: FadeTransition(
        opacity: _fadeAnimation,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 30),
              // Animasi Hero untuk Foto Profil
              const Center(
                child: Hero(
                  tag: 'profile-photo',
                  child: CircleAvatar(
                    radius: 70,
                    backgroundColor: Colors.blueAccent,
                    child: CircleAvatar(
                      radius: 65,
                      backgroundImage: AssetImage('assets/images/Profile.jpg'), // Perhatikan 'P' besar
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 25),
              

              SlideTransition(
                position: _slideAnimation,
                child: Column(
                  children: [
                    Text(
                      "Ahmad Raka Putra Pratama", 
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        fontSize: 26, 
                        fontWeight: FontWeight.w700,
                        color: Colors.black87
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      "Sistem Informasi - UAD",
                      style: GoogleFonts.poppins(fontSize: 16, color: Colors.grey[700]),
                    ),
                    const SizedBox(height: 30),
                    
                    // Card Informasi 
                    Card(
                      elevation: 4,
                      shadowColor: Colors.black26,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: Column(
                          children: [
                            const _InfoRow(icon: Icons.code_rounded, title: "Status", value: "Flutter Developer Student"),
                            const Divider(height: 30),
                            const _InfoRow(icon: Icons.school_outlined, title: "Semester", value: "4"),
                            const Divider(height: 30),
                            const _InfoRow(icon: Icons.location_on_outlined, title: "Lokasi", value: "Yogyakarta, ID"),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const _InfoRow({required this.icon, required this.title, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: Colors.blueAccent, size: 28),
        const SizedBox(width: 15),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: GoogleFonts.poppins(fontSize: 14, color: Colors.grey[600])),
            Text(value, style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87)),
          ],
        ),
      ],
    );
  }
}