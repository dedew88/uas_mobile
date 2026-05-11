import 'package:flutter/material.dart';

class InputDataObat extends StatefulWidget {
  const InputDataObat({super.key});

  @override
  State<InputDataObat> createState() => _InputDataObatState();
}

class _InputDataObatState extends State<InputDataObat> {
  // Controller untuk TextField
  final TextEditingController kodeObatController = TextEditingController();
  final TextEditingController namaObatController = TextEditingController();

  // Nilai dropdown
  String? selectedJenis;
  String? selectedSatuan;

  // Variabel hasil (ditampilkan setelah tombol ditekan)
  String hasilKode = '';
  String hasilNama = '';
  String hasilJenis = '';
  String hasilSatuan = '';
  bool sudahProses = false;

  // Pilihan dropdown Jenis Obat
  final List<String> jenisObatList = [
    'Tablet',
    'Kapsul',
    'Sirup',
    'Injeksi',
    'Salep',
    'Tetes',
  ];

  // Pilihan dropdown Satuan
  final List<String> satuanList = [
    'Tablet',
    'Botol',
    'Ampul',
    'Tube',
    'Sachet',
    'Kapsul',
  ];

  void prosesData() {
    // Validasi sederhana
    if (kodeObatController.text.isEmpty ||
        namaObatController.text.isEmpty ||
        selectedJenis == null ||
        selectedSatuan == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Semua field wajib diisi!'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      hasilKode = kodeObatController.text;
      hasilNama = namaObatController.text;
      hasilJenis = selectedJenis!;
      hasilSatuan = selectedSatuan!;
      sudahProses = true;
    });
  }

  @override
  void dispose() {
    kodeObatController.dispose();
    namaObatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('InputDataObat'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── JUDUL ──
            const Text(
              'Input Data Obat',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text(
              'Lengkapi detail informasi obat di bawah ini',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),

            // ── CARD FORM ──
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // Input Kode Obat
                    const Text('Kode Obat',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: kodeObatController,
                      decoration: const InputDecoration(
                        hintText: 'Contoh: MD-001',
                        border: OutlineInputBorder(),
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Input Nama Obat
                    const Text('Nama Obat',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: namaObatController,
                      decoration: const InputDecoration(
                        hintText: 'Masukkan nama obat',
                        border: OutlineInputBorder(),
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Dropdown Jenis Obat
                    const Text('Jenis Obat',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    DropdownButtonFormField<String>(
                      initialValue: selectedJenis,
                      hint: const Text('Pilih jenis obat'),
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      ),
                      items: jenisObatList.map((jenis) {
                        return DropdownMenuItem(
                          value: jenis,
                          child: Text(jenis),
                        );
                      }).toList(),
                      onChanged: (val) => setState(() => selectedJenis = val),
                    ),
                    const SizedBox(height: 16),

                    // Dropdown Satuan
                    const Text('Satuan',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    DropdownButtonFormField<String>(
                      initialValue: selectedSatuan,
                      hint: const Text('Pilih satuan'),
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      ),
                      items: satuanList.map((satuan) {
                        return DropdownMenuItem(
                          value: satuan,
                          child: Text(satuan),
                        );
                      }).toList(),
                      onChanged: (val) => setState(() => selectedSatuan = val),
                    ),
                    const SizedBox(height: 24),

                    // Tombol Proses Data
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.check_circle),
                        label: const Text(
                          'Proses Data',
                          style: TextStyle(fontSize: 16),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: prosesData,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ── HASIL INPUT ──
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Hasil Input',
                  style: TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold),
                ),
                if (sudahProses)
                  ElevatedButton(
                    onPressed: () {
                      // tombol preview — bisa dikembangkan
                      showDialog(
                        context: context,
                        builder: (_) => AlertDialog(
                          title: const Text('Preview Data Obat'),
                          content: Text(
                            'Kode Obat : $hasilKode\n'
                            'Nama Obat : $hasilNama\n'
                            'Jenis Obat : $hasilJenis\n'
                            'Satuan     : $hasilSatuan',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context),
                              child: const Text('Tutup'),
                            )
                          ],
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Preview'),
                  ),
              ],
            ),
            const SizedBox(height: 12),

            // Card hasil
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: sudahProses
                    ? Column(
                        children: [
                          _hasilRow('Kode Obat', hasilKode),
                          const Divider(),
                          _hasilRow('Nama Obat', hasilNama),
                          const Divider(),
                          _hasilRow('Jenis Obat', hasilJenis),
                          const Divider(),
                          _hasilRow('Satuan', hasilSatuan),
                        ],
                      )
                    : const Text(
                        'Belum ada data. Isi form dan tekan Proses Data.',
                        style: TextStyle(color: Colors.grey),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget helper untuk baris hasil
  Widget _hasilRow(String label, String nilai) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            child: Text(
              '$label:',
              style: const TextStyle(color: Colors.grey),
            ),
          ),
          Text(
            nilai,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }
}