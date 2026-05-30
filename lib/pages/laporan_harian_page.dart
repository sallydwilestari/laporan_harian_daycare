import 'dart:math';
import 'package:flutter/material.dart';
import '../widgets/iphone_frame.dart';

class LaporanHarianPage extends StatefulWidget {
  const LaporanHarianPage({super.key});

  @override
  State<LaporanHarianPage> createState() =>
      _LaporanHarianPageState();
}

class _LaporanHarianPageState
    extends State<LaporanHarianPage> {

  int makan = 25;
  int bermain = 25;
  int tidur = 25;
  int belajar = 25;

  void ubahAktivitas() {
    Random r = Random();

    makan = r.nextInt(30) + 20;
    bermain = r.nextInt(25) + 20;
    tidur = r.nextInt(20) + 15;

    belajar =
        100 - makan - bermain - tidur;

    if (belajar < 5) {
      belajar = 5;
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
          Colors.grey.shade300,

      body: IphoneFrame(
        child: SingleChildScrollView(
          child: Padding(
            padding:
                const EdgeInsets.only(
              top: 55,
              left: 12,
              right: 12,
              bottom: 20,
            ),
            child: Column(
              children: [

                const Row(
                  children: [
                    Text(
                      "☁️",
                      style: TextStyle(
                        fontSize: 30,
                      ),
                    ),
                    Spacer(),
                    Text(
                      "🌈",
                      style: TextStyle(
                        fontSize: 30,
                      ),
                    ),
                  ],
                ),

                const SizedBox(
                  height: 10,
                ),

                // JUDUL
                Container(
                  width:
                      double.infinity,

                  padding:
                      const EdgeInsets.all(
                    15,
                  ),

                  decoration:
                      BoxDecoration(
                    color:
                        Colors.white,

                    borderRadius:
                        BorderRadius.circular(
                      18,
                    ),

                    boxShadow: const [
                      BoxShadow(
                        color:
                            Colors.black12,
                        blurRadius: 8,
                      ),
                    ],
                  ),

                  child: const Center(
                    child: Text(
                      "📋 Laporan Hari Ini",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                  height: 15,
                ),

                // AKTIVITAS
                Container(
                  padding:
                      const EdgeInsets.all(
                    15,
                  ),

                  decoration:
                      BoxDecoration(
                    color:
                        Colors.white,

                    borderRadius:
                        BorderRadius.circular(
                      18,
                    ),

                    boxShadow: const [
                      BoxShadow(
                        color:
                            Colors.black12,
                        blurRadius: 8,
                      ),
                    ],
                  ),

                  child: Column(
                    children: [

                      const Text(
                        "📊 Aktivitas Hari Ini",
                        style: TextStyle(
                          fontSize: 17,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                        height: 15,
                      ),

                      progress(
                        "🍽️ Makan",
                        makan,
                      ),

                      progress(
                        "🎮 Bermain",
                        bermain,
                      ),

                      progress(
                        "😴 Tidur",
                        tidur,
                      ),

                      progress(
                        "📚 Belajar",
                        belajar,
                      ),

                      const SizedBox(
                        height: 10,
                      ),

                      SizedBox(
                        width:
                            double.infinity,

                        child:
                            ElevatedButton(
                          onPressed:
                              ubahAktivitas,

                          style:
                              ElevatedButton.styleFrom(
                            backgroundColor:
                                Colors
                                    .deepPurple,

                            foregroundColor:
                                Colors
                                    .white,

                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(
                                15,
                              ),
                            ),
                          ),

                          child:
                              const Text(
                            "Ubah Aktivitas",
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(
                  height: 15,
                ),

                infoCard(
                  "🍽️ Makan 4 Kali",
                  "Makan pagi, siang, sore dan camilan",
                  "assets/makan.jpg",
                ),

                infoCard(
                  "🤝 Sikap & Sosialisasi",
                  "Berinteraksi baik dengan teman",
                  "assets/sosial.jpg",
                ),

                infoCard(
                  "💊 Kesehatan Anak",
                  "Tidak demam dan aktif bermain",
                  "assets/sehat.jpg",
                ),

                infoCard(
                  "🏃 Pertumbuhan Fisik",
                  "Berat badan stabil",
                  "assets/fisik.jpg",
                ),

                infoCard(
                  "👨‍👩‍👧 Catatan Untuk Orang Tua",
                  "Hari ini anak aktif dan ceria",
                  "assets/catatan.jpg",
                ),

                const SizedBox(
                  height: 15,
                ),

                SizedBox(
                  width:
                      double.infinity,

                  child:
                      ElevatedButton(
                    onPressed: () {},

                    style:
                        ElevatedButton.styleFrom(
                      backgroundColor:
                          Colors
                              .deepPurple,

                      foregroundColor:
                          Colors.white,

                      shape:
                          RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(
                          15,
                        ),
                      ),
                    ),

                    child: const Text(
                      "Kembali Ke Beranda",
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget progress(
    String judul,
    int nilai,
  ) {
    return Padding(
      padding:
          const EdgeInsets.only(
        bottom: 12,
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Text(
            "$judul ($nilai%)",
          ),

          const SizedBox(
            height: 5,
          ),

          ClipRRect(
            borderRadius:
                BorderRadius.circular(
              10,
            ),

            child:
                LinearProgressIndicator(
              value: nilai / 100,
              minHeight: 8,

              backgroundColor:
                  Colors.deepPurple
                      .shade100,

              valueColor:
                  const AlwaysStoppedAnimation(
                Colors.deepPurple,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget infoCard(
    String judul,
    String isi,
    String gambar,
  ) {
    return Container(
      margin:
          const EdgeInsets.only(
        bottom: 15,
      ),

      padding:
          const EdgeInsets.all(
        12,
      ),

      decoration:
          BoxDecoration(
        color: Colors.white,

        borderRadius:
            BorderRadius.circular(
          18,
        ),

        boxShadow: const [
          BoxShadow(
            color:
                Colors.black12,
            blurRadius: 8,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,

        children: [

          Text(
            judul,
            style:
                const TextStyle(
              fontSize: 16,
              fontWeight:
                  FontWeight.bold,
            ),
          ),

          const SizedBox(
            height: 10,
          ),

          ClipRRect(
            borderRadius:
                BorderRadius.circular(
              15,
            ),

            child: Container(
              color:
                  Colors.grey.shade100,

              child: AspectRatio(
                aspectRatio: 16 / 9,

                child: Image.asset(
                  gambar,
                  fit:
                      BoxFit.contain,
                ),
              ),
            ),
          ),

          const SizedBox(
            height: 10,
          ),

          Text(
            isi,
          ),
        ],
      ),
    );
  }
}