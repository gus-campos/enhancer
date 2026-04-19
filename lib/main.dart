import 'package:enhancer/stat_slider.dart';
import 'package:enhancer/stats_pager.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Enhacer',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.indigo,
          brightness: Brightness.light,
        ),
      ),
      home: const StatsView(title: 'Stats Page'),
    );
  }
}

class StatsView extends StatefulWidget {
  final String title;

  const StatsView({super.key, required this.title});

  @override
  State<StatsView> createState() => _StatsViewState();
}

class _StatsViewState extends State<StatsView> {
  // Stats

  final List<Widget> statsSliders = [
    StatSlider(label: "Timidez", color: Colors.teal),
    StatSlider(label: "Raiva", color: Colors.red),
    StatSlider(label: "Tédio", color: Colors.blueGrey),
    StatSlider(label: "Medo", color: Colors.deepPurple),
    StatSlider(label: "Vergonha", color: Colors.pinkAccent),
    StatSlider(label: "Energia", color: Colors.orange),
    StatSlider(label: "Alegria", color: Colors.yellow),
    StatSlider(label: "Tristeza", color: Colors.blue),
    StatSlider(label: "Empolgação", color: Colors.pink),
    StatSlider(label: "Depressão", color: Colors.indigo),
    StatSlider(label: "Ânimo", color: Colors.green),
    StatSlider(label: "Ansiedade", color: Colors.purple),
    StatSlider(label: "Estresse", color: Colors.red),
    StatSlider(label: "Tensão", color: Colors.blueGrey),
    StatSlider(label: "Frustração", color: Colors.deepOrange),
    StatSlider(label: "Cansaço", color: Colors.pink),
  ];

  // Page Controller

  final PageController pageController = PageController();

  void _next() {
    pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.ease,
    );
  }

  void _previous() {
    pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.ease,
    );
  }

  // ----

  int currentPage = 0;

  final iconSize = 30.0;

  final itemsPerPage = 5;

  int get totalPages => (statsSliders.length / itemsPerPage).ceil();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                Padding(
                  padding: EdgeInsetsGeometry.only(bottom: 24),
                  child: StatsPager(
                    statsSliders: statsSliders,
                    controller: pageController,
                    itemsPerPage: 5,
                    onPageChanged: (index) {
                      setState(() {
                        currentPage = index + 1;
                      });
                    },
                  ),
                ),
              ],
            ),
          ),

          Divider(height: 0),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  iconSize: iconSize,
                  icon: const Icon(Icons.arrow_back),
                  onPressed: _previous,
                ),

                Text("${currentPage} / ${totalPages}", style: TextStyle(fontSize: 18),),

                IconButton(
                  iconSize: iconSize,
                  icon: const Icon(Icons.arrow_forward),
                  onPressed: _next,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
