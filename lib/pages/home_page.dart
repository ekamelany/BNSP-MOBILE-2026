import 'package:flutter/material.dart';

import '../database/database_helper.dart';
import 'tugas_penting_page.dart';
import 'tugas_biasa_page.dart';
import 'daftar_tugas_page.dart';
import 'pengaturan_page.dart';

class HomePage extends StatefulWidget {

  @override
  State<HomePage> createState() =>
      _HomePageState();
}

class _HomePageState
    extends State<HomePage> {

  int tugasSelesai = 0;
  int tugasBelum = 0;

  // ======================
  // DATA GRAFIK HARIAN
  // ======================

  Map<String, int> statistikHarian = {

    "Sen": 0,
    "Sel": 0,
    "Rab": 0,
    "Kam": 0,
    "Jum": 0,
    "Sab": 0,
    "Min": 0,

  };

  // ======================
  // AMBIL DATA SQLITE
  // ======================

  void getStatistik() async {

    final data =
    await DatabaseHelper.getData();

    int selesai = 0;
    int belum = 0;

    Map<String, int> harian = {

      "Sen": 0,
      "Sel": 0,
      "Rab": 0,
      "Kam": 0,
      "Jum": 0,
      "Sab": 0,
      "Min": 0,

    };

    for(var tugas in data){

      if(tugas['selesai'] == 1){

        selesai++;

        DateTime tanggal =
        DateTime.parse(tugas['tanggal']);

        int hari = tanggal.weekday;

        if(hari == 1){
          harian["Sen"] =
              harian["Sen"]! + 1;
        }

        if(hari == 2){
          harian["Sel"] =
              harian["Sel"]! + 1;
        }

        if(hari == 3){
          harian["Rab"] =
              harian["Rab"]! + 1;
        }

        if(hari == 4){
          harian["Kam"] =
              harian["Kam"]! + 1;
        }

        if(hari == 5){
          harian["Jum"] =
              harian["Jum"]! + 1;
        }

        if(hari == 6){
          harian["Sab"] =
              harian["Sab"]! + 1;
        }

        if(hari == 7){
          harian["Min"] =
              harian["Min"]! + 1;
        }

      } else {

        belum++;
      }
    }

    setState(() {

      tugasSelesai = selesai;
      tugasBelum = belum;

      statistikHarian = harian;

    });
  }

  @override
  void initState() {
    super.initState();
    getStatistik();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(

        backgroundColor: Colors.teal,

        title: Text(
          "Beranda",
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),

      body: SingleChildScrollView(

        child: Padding(

          padding: EdgeInsets.all(20),

          child: Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

              // ======================
              // HELLO
              // ======================

              Text(

                "Halo, User! 👋",

                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Text(

                "Senin, 4 Mei 2026",

                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 16,
                ),
              ),

              SizedBox(height: 20),

              // ======================
              // STATUS
              // ======================

              Row(
                children: [

                  Expanded(
                    child: Container(

                      padding: EdgeInsets.all(15),

                      decoration: BoxDecoration(

                        color: Colors.white,

                        borderRadius:
                        BorderRadius.circular(15),

                        border: Border.all(
                          color: Colors.grey.shade300,
                        ),
                      ),

                      child: Column(

                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          Text(

                            "TUGAS SELESAI",

                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 10),

                          Text(

                            "$tugasSelesai",

                            style: TextStyle(
                              fontSize: 40,
                              color: Colors.green,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                        ],
                      ),
                    ),
                  ),

                  SizedBox(width: 15),

                  Expanded(
                    child: Container(

                      padding: EdgeInsets.all(15),

                      decoration: BoxDecoration(

                        color: Colors.white,

                        borderRadius:
                        BorderRadius.circular(15),

                        border: Border.all(
                          color: Colors.grey.shade300,
                        ),
                      ),

                      child: Column(

                        crossAxisAlignment:
                        CrossAxisAlignment.start,

                        children: [

                          Text(

                            "BELUM SELESAI",

                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 10),

                          Text(

                            "$tugasBelum",

                            style: TextStyle(
                              fontSize: 40,
                              color: Colors.red,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                        ],
                      ),
                    ),
                  ),

                ],
              ),

              SizedBox(height: 20),

              // ======================
              // GRAFIK BONUS
              // ======================

              Container(

                width: double.infinity,
                padding: EdgeInsets.all(20),

                decoration: BoxDecoration(

                  color: Colors.white,

                  borderRadius:
                  BorderRadius.circular(15),

                  border: Border.all(
                    color: Colors.grey.shade300,
                  ),
                ),

                child: Column(

                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    Text(

                      "TUGAS SELESAI / HARI [BONUS]",

                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),

                    SizedBox(height: 20),

                    Row(

                      mainAxisAlignment:
                      MainAxisAlignment.spaceAround,

                      crossAxisAlignment:
                      CrossAxisAlignment.end,

                      children: [

                        bar(
                            statistikHarian["Sen"]! * 20,
                            "Sen"
                        ),

                        bar(
                            statistikHarian["Sel"]! * 20,
                            "Sel"
                        ),

                        bar(
                            statistikHarian["Rab"]! * 20,
                            "Rab"
                        ),

                        bar(
                            statistikHarian["Kam"]! * 20,
                            "Kam"
                        ),

                        bar(
                            statistikHarian["Jum"]! * 20,
                            "Jum"
                        ),

                        bar(
                            statistikHarian["Sab"]! * 20,
                            "Sab"
                        ),

                        bar(
                            statistikHarian["Min"]! * 20,
                            "Min"
                        ),

                      ],
                    ),

                  ],
                ),
              ),

              SizedBox(height: 20),

              // ======================
              // MENU
              // ======================

              GridView.count(

                crossAxisCount: 2,

                shrinkWrap: true,

                physics:
                NeverScrollableScrollPhysics(),

                crossAxisSpacing: 15,
                mainAxisSpacing: 15,

                children: [

                  menuButton(

                    context,

                    "Tambah Tugas Penting",

                    Icons.add,
                    Colors.red,

                    TugasPentingPage(),
                  ),

                  menuButton(

                    context,

                    "Tambah Tugas Biasa",

                    Icons.add,
                    Colors.green,

                    TugasBiasaPage(),
                  ),

                  menuButton(

                    context,

                    "Daftar Tugas",

                    Icons.list,
                    Colors.blue,

                    DaftarTugasPage(),
                  ),

                  menuButton(

                    context,

                    "Pengaturan",

                    Icons.settings,
                    Colors.blueGrey,

                    PengaturanPage(),
                  ),

                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ======================
  // MENU BUTTON
  // ======================

  Widget menuButton(

      BuildContext context,
      String title,
      IconData icon,
      Color color,
      Widget page,

      ) {

    return InkWell(

      onTap: () async {

        await Navigator.push(

          context,

          MaterialPageRoute(
            builder: (context) => page,
          ),
        );

        // REFRESH DATA
        getStatistik();
      },

      child: Container(

        decoration: BoxDecoration(

          color: Colors.white,

          borderRadius:
          BorderRadius.circular(15),

          border: Border.all(
            color: Colors.grey.shade300,
          ),
        ),

        child: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Container(

              padding: EdgeInsets.all(15),

              decoration: BoxDecoration(

                color: color,

                borderRadius:
                BorderRadius.circular(15),
              ),

              child: Icon(

                icon,

                color: Colors.white,
                size: 30,
              ),
            ),

            SizedBox(height: 15),

            Text(

              title,

              textAlign: TextAlign.center,

              style: TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),

          ],
        ),
      ),
    );
  }

  // ======================
  // WIDGET BAR
  // ======================

  Widget bar(double tinggi, String hari){

    return Column(

      children: [

        Container(

          width: 30,

          height:
          tinggi == 0 ? 10 : tinggi,

          decoration: BoxDecoration(

            color: Colors.teal,

            borderRadius:
            BorderRadius.circular(5),
          ),
        ),

        SizedBox(height: 5),

        Text(hari),

      ],
    );
  }
}