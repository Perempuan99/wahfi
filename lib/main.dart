import 'package:flutter/material.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Portfolio Novi Wulandari',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.purple,
        fontFamily: 'Poppins',
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.purple,
        fontFamily: 'Poppins',
      ),
      home: const PortfolioPage(),
    );
  }
}

class PortfolioPage extends StatelessWidget {
  const PortfolioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).brightness == Brightness.dark
          ? Colors.black
          : Colors.grey.shade100,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // FOTO PROFIL
              AnimatedOpacity(
                opacity: 1.0,
                duration: const Duration(seconds: 2),
                child: Center(
                  child: CircleAvatar(
                    radius: 70,
                    backgroundImage: AssetImage('assets/images/novi.jpg'),
                  ),
                ),
              ),
              const SizedBox(height: 15),

              // NAMA
              const Text(
                "Novi Wulandari",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
              ),

              // JABATAN / ROLE
              Text(
                "Mahasiswa | Flutter Developer Enthusiast",
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey.shade600,
                ),
              ),

              const SizedBox(height: 20),
              const Divider(),

              // ABOUT ME
              buildSectionTitle("Tentang Saya"),
              const Text(
                "Saya Novi Wulandari, seorang mahasiswa yang antusias "
                "dalam bidang pengembangan aplikasi mobile menggunakan Flutter. "
                "Saya senang belajar UI/UX design dan membuat aplikasi yang "
                "user-friendly dan bermanfaat.",
                textAlign: TextAlign.center,
              ),

              const SizedBox(height: 20),

              // SKILLS
              buildSectionTitle("Keahlian"),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                children: [
                  buildSkillChip("Flutter"),
                  buildSkillChip("Dart"),
                  buildSkillChip("Firebase"),
                  buildSkillChip("UI/UX Design"),
                  buildSkillChip("Public Speaking"),
                ],
              ),

              const SizedBox(height: 20),

              // PROJECTS
              buildSectionTitle("Proyek"),
              buildProjectCard(
                "Aplikasi Catatan",
                "Aplikasi Flutter sederhana untuk menyimpan catatan harian.",
              ),
              buildProjectCard(
                "UI Design Travel App",
                "Desain antarmuka aplikasi travel modern dengan Figma.",
              ),

              const SizedBox(height: 20),

              // CONTACT
              buildSectionTitle("Kontak"),
              ListTile(
                leading: const Icon(Icons.email),
                title: const Text("nw636145@gmail.com"),
              ),
              ListTile(
                leading: const Icon(Icons.phone),
                title: const Text("+62 895-8023-29795"),
              ),
              ListTile(
                leading: const Icon(Icons.link),
                title: const Text("linkedin.com/in/noviwulandari"),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Widget Section Title
  Widget buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // Widget Skill Chip
  Widget buildSkillChip(String skill) {
    return Chip(
      label: Text(skill),
      backgroundColor: Colors.purple.shade100,
    );
  }

  // Widget Project Card
  Widget buildProjectCard(String title, String desc) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(desc),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {
          // Aksi ketika card ditekan
        },
      ),
    );
  }
}
