import 'package:flutter/material.dart';
import 'package:pertemuan01/api_service.dart';
import 'package:pertemuan01/auth_service.dart';
import 'package:pertemuan01/delivery_task_model.dart';
import 'package:pertemuan01/login_page.dart';
import 'package:pertemuan01/delivery_detail_page.dart';
// import tambahan


class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // instance ApiService
  final ApiService _apiService = ApiService();
  // future untuk hasil fetch
  late Future<List<DeliveryTask>> _tasksFuture;

  @override
  void initState() {
    super.initState();
    // panggil API
    _tasksFuture = _apiService.fetchDeliveryTasks();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('LogiTrack - Dashboard'),
        backgroundColor: Colors.blueAccent,
        actions: [ 
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              // Logout dan kembali ke halaman login
              await AuthService().signOut();
              if (context.mounted) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const LoginPage(),
                  ),
                );
              }
            },
          ),
        ],
      ),
      // REPLACED: ListView statis -> FutureBuilder
      body: FutureBuilder<List<DeliveryTask>>(
        future: _tasksFuture,
        builder: (context, snapshot) {
          // loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          // error
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }
          final data = snapshot.data;
            // data ada & tidak kosong
          if (data != null && data.isNotEmpty) {
            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: data.length,
              itemBuilder: (context, index) {
                final task = data[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 0),
                  child: ListTile(
                    leading: Icon(
                      task.isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
                      color: task.isCompleted ? Colors.green : Colors.grey,
                    ),
                    title: Text(task.title),
                    subtitle: Text('ID Tugas: ${task.id}'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DeliveryDetailPage(task: task),
                        ),
                      );
                    },
                  ),
                );
              },
            );
          }
          // data kosong
          return const Center(child: Text('Tidak ada data pengiriman.'));
        },
      ),
    );
  }
}