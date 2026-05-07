import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'config.dart';
import 'dashboard.dart';

class AssessmentScreen extends StatefulWidget {
  final int userId;
  final String userName;
  const AssessmentScreen({super.key, required this.userId, required this.userName});

  @override
  State<AssessmentScreen> createState() => _AssessmentScreenState();
}

class _AssessmentScreenState extends State<AssessmentScreen> {
  // Map untuk menyimpan jawaban (Value adalah beban skor)
  Map<String, int> answers = {
    "pola_makan": 0,
    "aktivitas": 0,
    "ngemil": 0,
    "gula": 0,
    "tidur": 0,
    "stres": 0,
    "keluarga": 0,
  };

  bool isLoading = false;

  Future<void> _submitAssessment() async {
    setState(() => isLoading = true);
    try {
      final url = Uri.parse('${AppConfig.apiUrl}/users/${widget.userId}/assessment');
      final response = await http.put(
        url,
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({"answers": answers}),
      );

      if (response.statusCode == 200) {
        if (mounted) {
          Navigator.pushReplacement(context, MaterialPageRoute(
            builder: (context) => DashboardScreen(userId: widget.userId, userName: widget.userName)
          ));
        }
      }
    } catch (e) {
      debugPrint("Error: $e");
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Analisis Risiko Kesehatan"), backgroundColor: const Color(0xFF4DB6AC)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildQuestion("Pola Makan Harian", "pola_makan", {
              "Teratur (3x sehari)": 0,
              "Sering telat makan": 5,
              "Hanya makan besar 1x": 10,
            }),
            _buildQuestion("Aktivitas Fisik", "aktivitas", {
              "Aktif Olahraga": 0,
              "Jarang Gerak": 10,
              "Sering Duduk (Sedenter)": 15,
            }),
            _buildQuestion("Kebiasaan Ngemil", "ngemil", {
              "Tidak Pernah": 0,
              "1-2x Sehari": 5,
              "Sering banget": 10,
            }),
            _buildQuestion("Konsumsi Gula/Manis", "gula", {
              "Rendah": 0,
              "Normal": 5,
              "Sangat Tinggi": 15,
            }),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity, height: 55,
              child: ElevatedButton(
                onPressed: isLoading ? null : _submitAssessment,
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF29B6F6)),
                child: isLoading ? const CircularProgressIndicator(color: Colors.white) : const Text("SIMPAN & LIHAT HASIL", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildQuestion(String title, String key, Map<String, int> options) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(color: Colors.grey[200], borderRadius: BorderRadius.circular(10)),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<int>(
              isExpanded: true,
              value: answers[key],
              items: options.entries.map((e) => DropdownMenuItem(value: e.value, child: Text(e.key))).toList(),
              onChanged: (val) => setState(() => answers[key] = val!),
            ),
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}