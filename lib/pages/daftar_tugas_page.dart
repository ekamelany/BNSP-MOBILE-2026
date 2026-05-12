import 'package:flutter/material.dart';
import '../database/database_helper.dart';

class DaftarTugasPage extends StatefulWidget {

  @override
  State<DaftarTugasPage> createState() =>
      _DaftarTugasPageState();
}

class _DaftarTugasPageState
    extends State<DaftarTugasPage> {

  List<Map<String, dynamic>> data = [];

  // AMBIL DATA
  void getData() async {

    final hasil =
    await DatabaseHelper.getData();

    setState(() {
      data = hasil;
    });
  }

  // UPDATE CHECKBOX
  void updateSelesai(int id, int value) async {

    await DatabaseHelper.updateStatus(id, value);

    getData();
  }

  @override
  void initState() {
    super.initState();
    getData();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text("Daftar Tugas"),
      ),

      body: ListView.builder(

        itemCount: data.length,

        itemBuilder: (context, index) {

          return ListTile(

            leading: Checkbox(

              value:
              data[index]['selesai'] == 1,

              onChanged: (value) {

                updateSelesai(
                  data[index]['id'],
                  value! ? 1 : 0,
                );

              },
            ),

            title: Text(
              data[index]['judul'],
            ),

            subtitle: Text(
              data[index]['kategori'],
            ),

            trailing: Icon(

              Icons.arrow_forward,

              color:
              data[index]['kategori'] == "Penting"
                  ? Colors.red
                  : Colors.green,
            ),
          );
        },
      ),
    );
  }
}