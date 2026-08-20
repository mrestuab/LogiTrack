import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pertemuan01/delivery_task_model.dart'; // Sesuaikan path jika berbeda

class DeliveryDetailPage extends StatefulWidget {
  final DeliveryTask task;
  
  const DeliveryDetailPage({super.key, required this.task});
  
  @override
  State<DeliveryDetailPage> createState() => 
    _DeliveryDetailPageState();
}

class _DeliveryDetailPageState extends State<DeliveryDetailPage> {
  XFile? _imageFile; // State untuk menyimpan file gambar
  
  // Fungsi untuk mengambil gambar dari kamera
  Future<void> _pickImageFromCamera() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? pickedFile = await picker.pickImage(source: 
        ImageSource.camera);
      
      if (pickedFile != null) {
        setState(() {
          _imageFile = pickedFile;
        });
      }
    } catch (e) {
      // Handle error, misal pengguna menolak izin
      print("Error picking image: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Gagal mengakses kamera.")),
      );
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Pengiriman"),
        backgroundColor: Colors.blueAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.task.title, 
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            
            Text(
              "ID Tugas: ${widget.task.id}",
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            
            Text(
              "Status: ${widget.task.isCompleted ? "Selesai" : "Dalam Proses"}",
              style: TextStyle(
                fontSize: 16,
                color: widget.task.isCompleted ? Colors.green : Colors.orange,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            
            // Area untuk menampilkan gambar atau placeholder
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(8),
              ),
              child: _imageFile != null
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.file(
                        File(_imageFile!.path),
                        fit: BoxFit.cover,
                      ),
                    )
                  : const Center(
                      child: Text("Belum ada gambar"),
                    ),
            ),
            const SizedBox(height: 24),
            
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.camera_alt),
                label: const Text("Ambil Foto Bukti"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  foregroundColor: Colors.white,
                ),
                onPressed: _pickImageFromCamera,
              ),
            ),
          ],
        ),
      ),
    );
  }
}