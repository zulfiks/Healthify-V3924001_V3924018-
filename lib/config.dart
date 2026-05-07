// lib/config.dart

class AppConfig {
  // Cukup ganti IP di sini saja setiap kali pindah jaringan
  static const String baseUrl = "http://10.111.10.161:5000";

  // Endpoint API (Otomatis mengikuti baseUrl)
  static const String apiUrl = "$baseUrl/api";
}