import 'package:flutter/material.dart';
import 'package:ramdhani_4/pages/register_page.dart';
import 'package:ramdhani_4/widgets/chip_widget.dart';
import 'package:ramdhani_4/widgets/header_widget.dart';
import 'package:ramdhani_4/widgets/quest_widget.dart';
import 'package:ramdhani_4/models/user_data.dart';
import 'package:ramdhani_4/models/quest.dart';
import 'package:ramdhani_4/pages/detail_quest_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Pertemuan 5 - Adventure Guild',
      initialRoute: "/register",
      routes: {
        "/": (context) => const HomePage(),
        "/register": (context) => const RegisterPage(),
      }
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Quest> quests = [
    Quest(
      title: "Mengalahkan Slime",
      rank: "E",
      reward: "100 Gold",
      image: "https://picsum.photos/id/10/200/300",
      desc: "Pergi ke hutan pemula dan kalahkan 10 slime hijau yang mengganggu ladang warga.",
    ),
    Quest(
      title: "Mengawal Pedagang",
      rank: "C",
      reward: "500 Gold",
      image: "https://picsum.photos/id/11/200/300",
      desc: "Kawal pedagang dari kota awal menuju ibukota. Waspada terhadap serangan goblin di tengah perjalanan.",
    ),
    Quest(
      title: "Memburu Naga",
      rank: "S",
      reward: "10000 Gold",
      image: "https://picsum.photos/id/12/200/300",
      desc: "Kalahkan naga api yang bersembunyi di gunung berapi. Quest ini sangat berbahaya, pastikan party anda sudah siap.",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    // Mendapatkan data user dari parameter routing
    final userData = ModalRoute.of(context)?.settings.arguments as UserData?;
    
    // Default data jika user membuka HomePage langsung tanpa register
    final String name = userData?.nama ?? "Guest";
    final String role = userData?.job ?? "Novice";
    final int level = userData?.level ?? 1;
    final String rank = userData?.rank ?? "F";

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Adventure Guild",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        backgroundColor: Colors.purpleAccent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HeaderWidget(
              name: name,
              role: role,
              level: level,
              rank: rank,
            ),
            const SizedBox(height: 12),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ChipWidget(
                  color: Colors.redAccent,
                  label: "HP",
                  icon: Icons.favorite,
                  value: 9999,
                ),
                ChipWidget(
                  color: Colors.greenAccent,
                  label: "MP",
                  icon: Icons.water_drop,
                  value: 9999,
                ),
                ChipWidget(
                  color: Colors.blueAccent,
                  label: "EXP",
                  icon: Icons.star,
                  value: 9999,
                )
              ],
            ),
            const SizedBox(height: 16),
            const Text(
              "Quest List",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.separated(
                itemCount: quests.length,
                separatorBuilder: (context, index) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final quest = quests[index];
                  return QuestWidget(
                    quest: quest,
                    onTap: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DetailQuestPage(quest: quest),
                        ),
                      );

                      if (result == true) {
                        setState(() {
                          quest.isTaken = true;
                        });
                      }
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
