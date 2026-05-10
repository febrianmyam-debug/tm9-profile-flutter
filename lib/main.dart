import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      ),
      home: const ProfilePage(),
    );
  }
}

class ProfileData {
  static const String name = 'Febrian Muhammad';
  static const String nim = '187241051';
  static const String prodi = 'Information System';
  static const String fakultas = 'Science & Technology';
  static const String universitas = 'Airlangga';
  static const String kota = 'Gresik';

  // Fix 3: removed nullable (String?) since it always has a value
  static const String photoAssetPath = 'assets/images/foto.png';

  static const String wa = 'https://wa.me/6285175123482';
  static const String email = 'mailto:febrianmyam@gmail.com';
  static const String instagramUrl = 'https://instagram.com/its.febrian';
  static const String linkedinUrl = 'https://linkedin.com/in/febrianmuhammad';
  static const String githubUrl = 'https://github.com/febrianmyam';
}

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  int _selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),

      // APP BAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.black),
          onPressed: () {},
        ),
        title: const Text(
          'Profile',
          style: TextStyle(
            color: Colors.black,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      // BODY
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 32),

            // FOTO
            Center(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(16),
                child: _buildProfilePhoto(),
              ),
            ),

            const SizedBox(height: 16),

            // NAMA
            Text(
              ProfileData.name,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),

            const SizedBox(height: 4),

            // NIM
            Text(
              ProfileData.nim,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 24),

            // CARD ABOUT ME
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      // Fix 2: replaced deprecated withOpacity with withValues
                      color: Colors.black.withValues(alpha: 0.06),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 16),
                      child: Text(
                        'About Me',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    const Divider(
                      height: 1,
                      color: Color(0xFFEEEEEE),
                    ),

                    _infoRow('Bachelor', ProfileData.prodi),
                    _infoRow('Faculty', ProfileData.fakultas),
                    _infoRow('University', ProfileData.universitas),
                    _infoRow('Origin', ProfileData.kota),

                    // CONTACT
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Contact',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),

                          const SizedBox(height: 12),

                          Row(
                            children: [
                              // Fix 1: pass IconData instead of Icon widget
                              _contactIcon(
                                FontAwesomeIcons.whatsapp,
                                ProfileData.wa,
                              ),
                              _contactIcon(
                                FontAwesomeIcons.envelope,
                                ProfileData.email,
                              ),
                              _contactIcon(
                                FontAwesomeIcons.instagram,
                                ProfileData.instagramUrl,
                              ),
                              _contactIcon(
                                FontAwesomeIcons.linkedin,
                                ProfileData.linkedinUrl,
                              ),
                              _contactIcon(
                                FontAwesomeIcons.github,
                                ProfileData.githubUrl,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 32),

            // BUTTON
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Navigasi ke Edit Profil'),
                      ),
                    );
                  },
                  icon: const Icon(Icons.edit, size: 16),
                  label: const Text(
                    'Edit Profil',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 32),
          ],
        ),
      ),

      // BOTTOM NAVBAR
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  // FOTO PROFIL
  // Fix 3: removed null check since photoAssetPath is non-nullable
  Widget _buildProfilePhoto() {
    const double size = 130;
    return Image.asset(
      ProfileData.photoAssetPath,
      width: size,
      height: size,
      fit: BoxFit.cover,
      // fallback if asset not found
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: size,
          height: size,
          color: const Color(0xFFCC0000),
          child: const Icon(
            Icons.person,
            size: 60,
            color: Colors.white,
          ),
        );
      },
    );
  }

  // INFO ROW
  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            value,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }

  // CONTACT ICON
  // Fix 1: changed parameter type from Icon to IconData, use FaIcon inside
  Widget _contactIcon(var iconData, String url) {
    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: InkWell(
        onTap: () {
          debugPrint('Buka: $url');
        },
        borderRadius: BorderRadius.circular(50),
        child: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.black,
              width: 1.5,
            ),
          ),
          child: Center(
            child: FaIcon(iconData, size: 18),
          ),
        ),
      ),
    );
  }
}