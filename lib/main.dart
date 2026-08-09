import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';
import 'package:flutter/material.dart';
import 'screens/role_selection_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const PetalBridgeApp());
}
class PetalBridgeApp extends StatelessWidget {
  const PetalBridgeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PetalBridge',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Arial',
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9F4),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Navigation bar
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 20,
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.local_florist,
                      color: Color(0xFF7B4F35),
                      size: 32,
                    ),
                    const SizedBox(width: 10),
                    const Text(
                      'PetalBridge',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF4A3024),
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {},
                      child: const Text('How it works'),
                    ),
                    const SizedBox(width: 12),
                    OutlinedButton(
                      onPressed: () {},
                      child: const Text('About us'),
                    ),
                  ],
                ),
              ),

              // Hero section
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 60,
                ),
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1000),
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE8F2E3),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: const Text(
                            '🌸 Turning floral waste into opportunity',
                            style: TextStyle(
                              color: Color(0xFF45613C),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),

                        const SizedBox(height: 28),

                        const Text(
                          'Flower waste doesn’t have to be waste.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 46,
                            height: 1.1,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF3E2A21),
                          ),
                        ),

                        const SizedBox(height: 20),

                        const Text(
                          'PetalBridge connects temples, wedding venues and flower sellers '
                          'with businesses that can give discarded flowers a second life.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 18,
                            height: 1.5,
                            color: Color(0xFF6D625D),
                          ),
                        ),

                        const SizedBox(height: 40),

                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 16,
                          runSpacing: 16,
                          children: [
                            ElevatedButton.icon(
                             onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const RoleSelectionPage(),
    ),
  );
},
                              icon: const Icon(Icons.eco),
                              label: const Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 14,
                                ),
                                child: Text(
                                  'I have flower waste',
                                  style: TextStyle(fontSize: 16),
                                ),
                              ),
                            ),
                            OutlinedButton.icon(
                              onPressed: () {Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const RoleSelectionPage(),
    ),
  );},
                              icon: const Icon(Icons.search),
                              label: const Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 14,
                                ),
                                child: Text(
                                  'I need flower waste',
                                  style: TextStyle(fontSize: 16),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // How it works
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 55,
                ),
                color: Colors.white,
                child: Column(
                  children: [
                    const Text(
                      'How PetalBridge works',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF3E2A21),
                      ),
                    ),

                    const SizedBox(height: 35),

                    Wrap(
                      alignment: WrapAlignment.center,
                      spacing: 25,
                      runSpacing: 25,
                      children: const [
                        StepCard(
                          number: '01',
                          icon: Icons.recycling,
                          title: 'Collect',
                          description:
                              'Flower waste is collected from temples, events and vendors.',
                        ),
                        StepCard(
                          number: '02',
                          icon: Icons.connect_without_contact,
                          title: 'Connect',
                          description:
                              'We connect waste providers with businesses that can reuse it.',
                        ),
                        StepCard(
                          number: '03',
                          icon: Icons.currency_rupee,
                          title: 'Create value',
                          description:
                              'Flowers become useful products instead of ending up as waste.',
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              // Footer
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(25),
                color: const Color(0xFF3E2A21),
                child: const Text(
                  'PetalBridge • Give flowers a second life 🌱',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class StepCard extends StatelessWidget {
  final String number;
  final IconData icon;
  final String title;
  final String description;

  const StepCard({
    super.key,
    required this.number,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 280,
      child: Card(
        elevation: 0,
        color: const Color(0xFFFFF9F4),
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              Text(
                number,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF8B6B55),
                ),
              ),
              const SizedBox(height: 12),
              Icon(
                icon,
                size: 38,
                color: Color(0xFF7B4F35),
              ),
              const SizedBox(height: 15),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3E2A21),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                description,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  height: 1.4,
                  color: Color(0xFF6D625D),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}