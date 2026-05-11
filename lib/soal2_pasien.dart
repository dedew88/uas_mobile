import 'package:flutter/material.dart';

class InputDataPasien extends StatefulWidget {
  const InputDataPasien({super.key});

  @override
  State<InputDataPasien> createState() => _InputDataPasienState();
}

class _InputDataPasienState extends State<InputDataPasien> {
  // Controllers
  final TextEditingController noIdController = TextEditingController();
  final TextEditingController namaController = TextEditingController();
  final TextEditingController alamatController = TextEditingController();
  final TextEditingController usiaController = TextEditingController();
  final TextEditingController tinggiController = TextEditingController();
  final TextEditingController beratController = TextEditingController();

  // Dropdown values
  String? selectedKelamin;
  String? selectedGoldar;

  // Hasil
  bool sudahProses = false;
  Map<String, String> hasilData = {};

  final List<String> kelaminList = ['Laki-laki', 'Perempuan'];
  final List<String> goldarList = ['A', 'B', 'AB', 'O'];

  void prosesData() {
    if (noIdController.text.isEmpty ||
        namaController.text.isEmpty ||
        alamatController.text.isEmpty ||
        usiaController.text.isEmpty ||
        tinggiController.text.isEmpty ||
        beratController.text.isEmpty ||
        selectedKelamin == null ||
        selectedGoldar == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Semua field wajib diisi!'),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }

    setState(() {
      hasilData = {
        'No ID Pasien': noIdController.text,
        'Nama Lengkap': namaController.text,
        'Alamat': alamatController.text,
        'Usia': '${usiaController.text} Thn',
        'Jenis Kelamin': selectedKelamin!,
        'Tinggi': '${tinggiController.text} cm',
        'Berat': '${beratController.text} kg',
        'Golongan Darah': selectedGoldar!,
      };
      sudahProses = true;
    });
  }

  @override
  void dispose() {
    noIdController.dispose();
    namaController.dispose();
    alamatController.dispose();
    usiaController.dispose();
    tinggiController.dispose();
    beratController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('InputDataPasien'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── JUDUL ──
            const Text(
              'Input Data Pasien',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text(
              'Lengkapi informasi medis pasien dengan teliti',
              style: TextStyle(color: Colors.grey),
            ),
            const SizedBox(height: 24),

            // ── CARD FORM ──
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    // No ID Pasien
                    const Text('No ID Pasien',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: noIdController,
                      decoration: const InputDecoration(
                        hintText: 'Contoh: P001',
                        prefixIcon: Icon(Icons.badge),
                        border: OutlineInputBorder(),
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Nama Lengkap
                    const Text('Nama Lengkap',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: namaController,
                      decoration: const InputDecoration(
                        hintText: 'Masukkan nama pasien',
                        prefixIcon: Icon(Icons.person),
                        border: OutlineInputBorder(),
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Alamat
                    const Text('Alamat Pasien',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: alamatController,
                      decoration: const InputDecoration(
                        hintText: 'Alamat lengkap tempat tinggal',
                        prefixIcon: Icon(Icons.home),
                        border: OutlineInputBorder(),
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Usia + Jenis Kelamin (2 kolom)
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Usia',
                                  style:
                                      TextStyle(fontWeight: FontWeight.w600)),
                              const SizedBox(height: 6),
                              TextField(
                                controller: usiaController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  hintText: 'Thn',
                                  prefixIcon: Icon(Icons.cake, size: 20),
                                  border: OutlineInputBorder(),
                                  contentPadding: EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 10),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Jenis Kelamin',
                                  style:
                                      TextStyle(fontWeight: FontWeight.w600)),
                              const SizedBox(height: 6),
                              DropdownButtonFormField<String>(
                                initialValue: selectedKelamin,
                                hint: const Text('Pilih'),
                                decoration: const InputDecoration(
                                  border: OutlineInputBorder(),
                                  contentPadding: EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 10),
                                ),
                                items: kelaminList.map((k) {
                                  return DropdownMenuItem(
                                      value: k, child: Text(k));
                                }).toList(),
                                onChanged: (val) =>
                                    setState(() => selectedKelamin = val),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Tinggi + Berat (2 kolom)
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Tinggi',
                                  style:
                                      TextStyle(fontWeight: FontWeight.w600)),
                              const SizedBox(height: 6),
                              TextField(
                                controller: tinggiController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  hintText: 'cm',
                                  prefixIcon:
                                      Icon(Icons.height, size: 20),
                                  border: OutlineInputBorder(),
                                  contentPadding: EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 10),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Berat',
                                  style:
                                      TextStyle(fontWeight: FontWeight.w600)),
                              const SizedBox(height: 6),
                              TextField(
                                controller: beratController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  hintText: 'kg',
                                  prefixIcon: Icon(Icons.monitor_weight,
                                      size: 20),
                                  border: OutlineInputBorder(),
                                  contentPadding: EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 10),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Golongan Darah
                    const Text('Golongan Darah',
                        style: TextStyle(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 6),
                    DropdownButtonFormField<String>(
                      initialValue: selectedGoldar,
                      hint: const Text('Pilih Golongan Darah'),
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                      ),
                      items: goldarList.map((g) {
                        return DropdownMenuItem(value: g, child: Text(g));
                      }).toList(),
                      onChanged: (val) =>
                          setState(() => selectedGoldar = val),
                    ),
                    const SizedBox(height: 24),

                    // Tombol Proses
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.save),
                        label: const Text(
                          'Proses Data Pasien',
                          style: TextStyle(fontSize: 16),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.indigo,
                          foregroundColor: Colors.white,
                          padding:
                              const EdgeInsets.symmetric(vertical: 14),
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
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: const [
                        Icon(Icons.check_circle, color: Colors.green),
                        SizedBox(width: 8),
                        Text(
                          'Hasil Input Data',
                          style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (!sudahProses)
                      const Text(
                        'Belum ada data. Isi form dan tekan Proses Data Pasien.',
                        style: TextStyle(color: Colors.grey),
                      )
                    else
                      ...hasilData.entries.map(
                        (e) => Column(
                          children: [
                            _hasilRow(e.key, e.value),
                            const Divider(height: 1),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _hasilRow(String label, String nilai) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          SizedBox(
            width: 130,
            child: Text(label,
                style: const TextStyle(color: Colors.grey, fontSize: 13)),
          ),
          Expanded(
            child: Text(nilai,
                style: const TextStyle(fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }
}