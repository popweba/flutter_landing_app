import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class A02PageUI extends StatefulWidget {
  const A02PageUI({super.key});

  @override
  State<A02PageUI> createState() => _A02PageUIState();
}

class _A02PageUIState extends State<A02PageUI> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ปุ่มย้อนกลับมุมบนซ้าย
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  padding: EdgeInsets.zero,
                  constraints: const BoxConstraints(),
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(
                    Icons.arrow_back_ios_new,
                    color: Colors.black87,
                    size: 24,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              // หัวข้อ Welcome to SAU
              Text(
                'Welcome to SAU',
                style: GoogleFonts.outfit(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF464444),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'ยินดีต้อนรับสู่มหาวิทยาลัยเอเชียอาคเนย์',
                style: GoogleFonts.outfit(
                  fontSize: 13,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 36),
              // ช่องกรอก Username , Email & Phone Number
              TextField(
                style: GoogleFonts.outfit(),
                decoration: InputDecoration(
                  hintText: 'Username , Email & Phone Number',
                  hintStyle: GoogleFonts.outfit(
                    color: const Color(0xFF666161),
                    fontSize: 14,
                  ),
                  filled: true,
                  fillColor: const Color(0xFFF3F3F3),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 18,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // ช่องกรอก Password
              TextField(
                obscureText: true,
                style: GoogleFonts.outfit(),
                decoration: InputDecoration(
                  hintText: 'Password',
                  hintStyle: GoogleFonts.outfit(
                    color: const Color(0xFF666161),
                    fontSize: 14,
                  ),
                  filled: true,
                  fillColor: const Color(0xFFF3F3F3),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 18,
                  ),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              // Forgot Password ?
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                    padding: EdgeInsets.zero,
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                  child: Text(
                    'Forgot Password ?',
                    style: GoogleFonts.outfit(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF2D2626),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 28),
              // ปุ่ม Sign in สีชมพู (กดแล้วแสดงรูป a01 เต็มหน้าจอแบบย้อนกลับได้ โดยไม่แก้หน้า a01_page_ui)
              SizedBox(
                width: double.infinity,
                height: 58,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => Scaffold(
                          backgroundColor: const Color(0xFFF89AEE),
                          body: SafeArea(
                            child: Stack(
                              children: [
                                Center(
                                  child: Image.asset(
                                    'assets/images/a01.png',
                                    width: double.infinity,
                                    fit: BoxFit.contain,
                                    errorBuilder:
                                        (context, error, stackTrace) =>
                                            const Icon(
                                      Icons.rocket_launch_rounded,
                                      size: 120,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                Positioned(
                                  top: 12,
                                  left: 12,
                                  child: IconButton(
                                    onPressed: () => Navigator.pop(context),
                                    icon: const Icon(
                                      Icons.arrow_back_ios_new,
                                      color: Colors.white,
                                      size: 24,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFF89AEE),
                    foregroundColor: Colors.white,
                    elevation: 2,
                    shadowColor: const Color(0xFFF89AEE).withOpacity(0.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: Text(
                    'Sign in',
                    style: GoogleFonts.outfit(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              // เส้นคั่น Or Sign up With
              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 2,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Colors.transparent,
                            const Color(0xFFF89AEE).withOpacity(0.6),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0),
                    child: Text(
                      'Or Sign up With',
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF555252),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      height: 2,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFFF89AEE).withOpacity(0.6),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              // ปุ่ม Social Login (Google, Facebook, Apple)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildSocialCircle(
                      'assets/icon/google.png', Icons.g_mobiledata),
                  const SizedBox(width: 20),
                  _buildSocialCircle(
                      'assets/icon/facebook.png', Icons.facebook),
                  const SizedBox(width: 20),
                  _buildSocialCircle('assets/icon/apple.png', Icons.apple),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialCircle(String assetPath, IconData fallbackIcon) {
    return InkWell(
      onTap: () {},
      borderRadius: BorderRadius.circular(30),
      child: Container(
        width: 54,
        height: 54,
        decoration: BoxDecoration(
          color: const Color(0xFFECE9EC),
          shape: BoxShape.circle,
          border: Border.all(
            color: const Color(0xFFF89AEE).withOpacity(0.4),
            width: 1,
          ),
        ),
        padding: const EdgeInsets.all(13),
        child: Image.asset(
          assetPath,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) => Icon(
            fallbackIcon,
            size: 28,
            color: Colors.black87,
          ),
        ),
      ),
    );
  }
}
 