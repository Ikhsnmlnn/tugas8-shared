import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:ihsan/model/TemaProvider.dart';
import 'package:ihsan/model/user_provider.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final TextEditingController namaController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final temaProvider = Provider.of<Temaprovider>(context);
    final userProvider = Provider.of<UserProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Pengaturan")),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: namaController,
              decoration: InputDecoration(
                labelText: "Masukkan Nama",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),

            ElevatedButton(
              onPressed: () {
                userProvider.saveUsername(namaController.text);
              },
              child: Text("Simpan Nama"),
            ),

            SizedBox(height: 30),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Mode Gelap"),
                Switch(
                  value: temaProvider.ModeGelap,
                  onChanged: (value) {
                    temaProvider.gantitema(value);
                  },
                ),
              ],
            ),
              Text(
              "Nama Pengguna: ${userProvider.username.isEmpty ? "Belum disimpan" : userProvider.username}",
              style: TextStyle(fontSize: 18),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
