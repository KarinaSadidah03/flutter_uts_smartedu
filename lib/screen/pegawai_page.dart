import 'package:flutter/material.dart';
import '../api/api_service.dart';
import '../model/model_pegawai.dart';
import 'edit_pegawai.dart';
import 'tambah_pegawai.dart';

class PegawaiPage extends StatefulWidget {
  const PegawaiPage({super.key});

  @override
  State<PegawaiPage> createState() => _PegawaiPageState();
}

class _PegawaiPageState extends State<PegawaiPage> {
  late Future<List<ModelPegawai>> pegawaiFuture;

  @override
  void initState() {
    super.initState();
    pegawaiFuture = ApiService.getPegawai();
  }

  void refreshData() {
    setState(() {
      pegawaiFuture = ApiService.getPegawai();
    });
  }

  void deletePegawai(int id) async {
    final res = await ApiService.deletePegawai(id);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(res['message'] ?? 'Gagal menghapus pegawai'),
        backgroundColor: res['isSuccess'] == true ? Colors.green : Colors.red,
      ),
    );
    if (res['isSuccess'] == true) refreshData();
  }

  void editPegawai(ModelPegawai pegawai) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => EditPegawaiPage(pegawai: pegawai)),
    );
    if (result == true) refreshData();
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Colors.deepOrange; // oranye
    final secondaryColor = Colors.blue[900]; // biru tua

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text('Daftar Pegawai'),
        backgroundColor: secondaryColor,
        centerTitle: true,
      ),
      body: FutureBuilder<List<ModelPegawai>>(
        future: pegawaiFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Gagal memuat data pegawai:\n${snapshot.error}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red),
              ),
            );
          }

          final data = snapshot.data;

          if (data == null || data.isEmpty) {
            return const Center(
              child: Text(
                'Belum ada data pegawai.',
                style: TextStyle(fontSize: 16),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async => refreshData(),
            color: primaryColor,
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: data.length,
              itemBuilder: (context, index) {
                final pegawai = data[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    title: Text(
                      pegawai.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    subtitle: Text(pegawai.position),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: Icon(Icons.edit, color: primaryColor),
                          tooltip: 'Edit Pegawai',
                          onPressed: () => editPegawai(pegawai),
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          tooltip: 'Hapus Pegawai',
                          onPressed: () => deletePegawai(pegawai.id),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const TambahPegawaiPage()),
          );
          if (result == true) refreshData();
        },
        backgroundColor: secondaryColor,
        child: const Icon(Icons.add),
        tooltip: 'Tambah Pegawai',
      ),
    );
  }
}
