import 'package:flutter/material.dart';
import 'package:shield_pulse/presentation/widgets/connect_button_widget.dart';
import 'package:shield_pulse/presentation/widgets/server_info_widget.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isConnected = false;
  String currentIp = '127.123.21.12';
  String connectionTime = '00:00:00';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Icon(Icons.settings, color: Colors.white),
                  const Text(
                    'Wing - VPN',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Icon(Icons.crop, color: Colors.yellow, size: 24),
                ],
              ),
            ),
            // Middle Section
            Column(
              children: [
                ServerInfoWidget(
                  country: 'United States',
                  ipAddress: currentIp,
                ),
                const SizedBox(height: 32),
                ConnectButtonWidget(
                  isConnected: isConnected,
                  onTap: () {
                    setState(() {
                      isConnected = !isConnected;
                      // Simulate connection time update (replace with actual logic)
                      if (isConnected) connectionTime = '00:00:01';
                    });
                  },
                ),
                const SizedBox(height: 16),
                Text(
                  'Status: ${isConnected ? 'Connected' : 'Not Connected'}',
                  style: TextStyle(
                    color: isConnected ? Colors.green : Colors.red,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            // Footer
            Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: Text(
                connectionTime,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}