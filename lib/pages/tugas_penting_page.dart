import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class TugasPentingPage extends StatefulWidget {

  @override
  State<TugasPentingPage> createState() =>
      _TugasPentingPageState();
}

class _TugasPentingPageState
    extends State<TugasPentingPage> {

  TextEditingController judul =
  TextEditingController();

  TextEditingController deskripsi =
  TextEditingController();

  DateTime? tanggal;

  // PILIH TANGGAL
  Future pilihTanggal() async {

    final pilih = await showDatePicker(

      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2024),
      lastDate: DateTime(2100),

    );

    if(pilih != null){

      setState(() {
        tanggal = pilih;
      });

    }
  }

  // SIMPAN DATA
  void simpan() async {

  // VALIDASI
  if(
  judul.text.isEmpty ||
      deskripsi.text.isEmpty ||
      tanggal == null
  ){

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Data belum lengkap"),
      ),
    );

    return;
  }

  try {

    // INSERT SQLITE
    await DatabaseHelper.insertData(

      judul.text,
      deskripsi.text,
      tanggal.toString(),
      "Penting",

    );

    print("BERHASIL");

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Tugas berhasil disimpan"),
      ),
    );

    Navigator.pop(context);

  } catch (e) {

    print(e);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("Error : $e"),
      ),
    );

  }
}
  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Tambah Tugas Penting"),
      ),

      body: Padding(
        padding: EdgeInsets.all(20),

        child: Column(
          children: [

            // TANGGAL
            ElevatedButton(

              onPressed: pilihTanggal,

              child: Text(

                tanggal == null
                    ? "Pilih Tanggal"
                    : "${tanggal!.day}/${tanggal!.month}/${tanggal!.year}",

              ),
            ),

            SizedBox(height: 20),

            // JUDUL
            TextField(

              controller: judul,

              decoration: InputDecoration(
                labelText: "Judul Tugas",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            // DESKRIPSI
            TextField(

              controller: deskripsi,
              maxLines: 4,

              decoration: InputDecoration(
                labelText: "Deskripsi",
                border: OutlineInputBorder(),
              ),
            ),

            SizedBox(height: 20),

            // BUTTON
            Row(
              children: [

                Expanded(
                  child: ElevatedButton(

                    onPressed: () {
                      Navigator.pop(context);
                    },

                    child: Text("Kembali"),
                  ),
                ),

                SizedBox(width: 10),

                Expanded(
                  child: ElevatedButton(

                    onPressed: simpan,

                    child: Text("Simpan"),
                  ),
                ),

              ],
            )

          ],
        ),
      ),
    );
  }
}