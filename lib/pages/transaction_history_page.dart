import 'package:flutter/material.dart';

class TransactionHistoryPage extends StatelessWidget {
  const TransactionHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Riwayat Transaksi')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.history, size: 64, color: Colors.blue),
            const SizedBox(height: 16),
            const Text('Fitur Riwayat Transaksi Segera Hadir!'),
            const Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Kami sedang menyiapkan integrasi data transaksi dari backend untuk memberikan pengalaman terbaik bagi Anda.',
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
