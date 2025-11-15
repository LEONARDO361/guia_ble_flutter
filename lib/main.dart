import 'package:flutter/material.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';
import 'package:flutter_tts/flutter_tts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: FaroDetector(),
    );
  }
}

class FaroDetector extends StatefulWidget {
  const FaroDetector({super.key});

  @override
  State<FaroDetector> createState() => _FaroDetectorState();
}

class _FaroDetectorState extends State<FaroDetector> {
  final FlutterTts tts = FlutterTts();

  final String faro1 = "Faro_Prueba";
  final String faro2 = "Faro_Prueba2";

  bool hablaste1 = false;
  bool hablaste2 = false;

  final int umbralRSSI = -70;

  @override
  void initState() {
    super.initState();
    iniciar();
  }

  void iniciar() async {
    await FlutterBluePlus.adapterState
        .where((s) => s == BluetoothAdapterState.on)
        .first;

    FlutterBluePlus.startScan(timeout: const Duration(seconds: 0));

    FlutterBluePlus.scanResults.listen((resultados) {
      for (var r in resultados) {
        final name = r.advertisementData.advName;
        final rssi = r.rssi;

        if (name == faro1) {
          if (rssi > umbralRSSI) {
            if (!hablaste1) {
              tts.speak("Está pasando por la sala C dos cero uno");
              hablaste1 = true;
            }
          } else {
            hablaste1 = false;
          }
        }

        if (name == faro2) {
          if (rssi > umbralRSSI) {
            if (!hablaste2) {
              tts.speak("Está pasando por la sala C dos cero dos");
              hablaste2 = true;
            }
          } else {
            hablaste2 = false;
          }
        }
      }
    });
  }

  @override
  void dispose() {
    FlutterBluePlus.stopScan();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text("Faro activo"),
      ),
    );
  }
}
