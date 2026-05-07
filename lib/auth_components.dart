import 'package:flutter/material.dart';

// --- 1. SETTING WARNA & KONSTANTA ASLI ---
const Color kPrimaryTeal = Color(0xFF4DB6AC); // Teal Muda
const Color kDarkTeal = Color(0xFF009688);    // Teal Tua
const Color kButtonBlue = Color(0xFF29B6F6);  // Biru Tombol
const Color kInputGlass = Color(0x4DAAAAAA);  // Abu-abu Transparan (Alpha 0.3 ~ 0x4D)

// --- 2. LOGO GAMBAR (Asli) ---
class HealthifyLogo extends StatelessWidget {
  final double size;
  const HealthifyLogo({super.key, this.size = 100});

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/models/logo.png', // Pastikan file ini ada di folder assets
      height: size,
      width: size,
      fit: BoxFit.contain,
    );
  }
}

// --- 3. INPUT FIELD (Gaya Transparan/Kaca) ---
class AuthInput extends StatelessWidget {
  final TextEditingController controller;
  final IconData icon;
  final String hint;
  final bool isObscure;
  final TextInputType keyboardType;

  const AuthInput({
    super.key,
    required this.controller,
    required this.icon,
    this.hint = "",
    this.isObscure = false,
    this.keyboardType = TextInputType.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        obscureText: isObscure,
        keyboardType: keyboardType,
        style: const TextStyle(fontWeight: FontWeight.bold), // Teks user tebal
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.black54),
          hintText: hint,
          filled: true,
          fillColor: kInputGlass, // <--- INI WARNA TRANSPARAN ASLIMU
          contentPadding: const EdgeInsets.symmetric(vertical: 15),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
        ),
      ),
    );
  }
}

// --- 4. TOMBOL UTAMA (Biru) ---
class AuthButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final bool isLoading;

  const AuthButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: kButtonBlue,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: isLoading
            ? const SizedBox(
                height: 24, width: 24,
                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3)
              )
            : Text(
                text,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16
                ),
              ),
      ),
    );
  }
}

// --- 5. BACKGROUND GRADASI & BUBBLE (Wrapper) ---
class AuthBackground extends StatelessWidget {
  final Widget child;

  const AuthBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false, 
      body: Stack(
        children: [
          // 1. Gradasi Teal Background
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [kPrimaryTeal, kDarkTeal],
              ),
            ),
          ),
          
          // 2. Bubble Hiasan (Posisi fix sesuai asli)
          const _Bubble(top: -50, left: -50, size: 200, opacity: 0.2),
          const _Bubble(bottom: 50, right: -50, size: 150, opacity: 0.2),
          const _Bubble(top: 100, right: 30, size: 80, opacity: 0.15),

          // 3. Konten Utama (Form)
          SafeArea(child: Center(child: child)),
        ],
      ),
    );
  }
}

// Widget Bubble Private
class _Bubble extends StatelessWidget {
  final double? top, left, right, bottom;
  final double size, opacity;

  const _Bubble({this.top, this.left, this.right, this.bottom, required this.size, required this.opacity});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top, left: left, right: right, bottom: bottom,
      child: Container(
        width: size, height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white.withValues(alpha: opacity),
        ),
      ),
    );
  }
}