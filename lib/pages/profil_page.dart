import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';

class ProfilePage extends StatefulWidget {
  final String username;
  final String email;
  final String hobby;

  const ProfilePage({
    super.key,
    required this.username,
    required this.email,
    required this.hobby,
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController hobbyController;
  late TextEditingController ageController;
  late TextEditingController originController;
  late TextEditingController descController;

  @override
  void initState() {
    super.initState();
    final user = context.read<UserProvider>();
    nameController = TextEditingController(text: user.username);
    emailController = TextEditingController(text: user.email);
    hobbyController = TextEditingController(text: user.hobby);
    ageController = TextEditingController(text: user.age.toString());
    originController = TextEditingController(text: user.origin);
    descController = TextEditingController(text: user.description);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xff72c6ef), Color(0xff004e8f)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              // 🔹 Header dengan tombol kembali
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Text(
                    'Edit Profile',
                    style: GoogleFonts.lato(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),

              // 🔹 Card utama berisi seluruh form
              Container(
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.25),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    // 🔹 Foto profil
                    const CircleAvatar(
                      radius: 60,
                      backgroundImage: NetworkImage(
                        'https://m.media-amazon.com/images/I/51SvD-Q7ZYL.jpg',
                      ),
                    ),
                    const SizedBox(height: 25),

                    // 🔹 Form input field
                    _buildTextField('Name', nameController),
                    const SizedBox(height: 15),
                    _buildTextField('Email', emailController),
                    const SizedBox(height: 15),
                    _buildTextField('Hobby', hobbyController),
                    const SizedBox(height: 15),
                    _buildTextField(
                      'Umur',
                      ageController,
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 15),
                    _buildTextField('Asal', originController),
                    const SizedBox(height: 15),
                    _buildTextField('Deskripsi', descController, maxLines: 3),

                    const SizedBox(height: 25),

                    // 🔹 Tombol Simpan
                    ElevatedButton.icon(
                      onPressed: () {
                        final age = int.tryParse(ageController.text) ?? 0;
                        context.read<UserProvider>().updateProfile(
                          nameController.text,
                          emailController.text,
                          hobbyController.text,
                          age,
                          originController.text,
                          descController.text,
                        );
                        Navigator.pop(context);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        minimumSize: const Size(double.infinity, 50),
                      ),
                      icon: const Icon(Icons.save),
                      label: const Text(
                        'Save Changes',
                        style: TextStyle(fontSize: 16),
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

  Widget _buildTextField(
    String label,
    TextEditingController controller, {
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      style: const TextStyle(color: Colors.black87),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: GoogleFonts.lato(
          color: Colors.black87,
          fontWeight: FontWeight.w500,
        ),
        filled: true,
        fillColor: Colors.grey.withValues(alpha: 0.1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
