import 'package:flutter/material.dart';
import 'provider_dashboard.dart';
import 'buyer_dashboard.dart';

class RoleSelectionPage extends StatelessWidget {
  const RoleSelectionPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9F4),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back,
            color: Color(0xFF3E2A21),
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'PetalBridge',
          style: TextStyle(
            color: Color(0xFF3E2A21),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 24,
            vertical: 35,
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 900,
              ),
              child: Column(
                children: [
                  const Text(
                    'What brings you to PetalBridge?',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3E2A21),
                    ),
                  ),

                  const SizedBox(height: 14),

                  const Text(
                    'Choose how you want to participate in the floral '
                    'waste circular economy.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      height: 1.5,
                      color: Color(0xFF6D625D),
                    ),
                  ),

                  const SizedBox(height: 45),

                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 25,
                    runSpacing: 25,
                    children: [
                      RoleCard(
                        icon: Icons.eco,
                        title: 'I have flower waste',
                        subtitle:
                            'I represent a temple, wedding, event, florist '
                            'or other source of floral waste.',
                        buttonText: 'Continue as Provider',
                        onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const ProviderDashboard(),
    ),
  );
},
                      ),
                      RoleCard(
                        icon: Icons.factory_outlined,
                        title: 'I need flower waste',
                        subtitle:
                            'I am a business looking for floral waste as '
                            'raw material for reuse.',
                        buttonText: 'Continue as Buyer',
                        onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const BuyerDashboard(),
    ),
  );
},
                      ),
                    ],
                  ),

                  const SizedBox(height: 45),

                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.recycling,
                        size: 20,
                        color: Color(0xFF6B8E5A),
                      ),
                      SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          'Together, we can turn floral waste into value.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Color(0xFF58734C),
                            fontWeight: FontWeight.w600,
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
      ),
    );
  }
}

class RoleCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final String buttonText;
  final VoidCallback onPressed;

  const RoleCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.buttonText,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 390,
      child: Card(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(
            color: Color(0xFFE8DDD5),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(30),
          child: Column(
            children: [
              Container(
                width: 70,
                height: 70,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F2E3),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(
                  icon,
                  size: 36,
                  color: const Color(0xFF58734C),
                ),
              ),

              const SizedBox(height: 22),

              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF3E2A21),
                ),
              ),

              const SizedBox(height: 12),

              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  height: 1.5,
                  color: Color(0xFF6D625D),
                ),
              ),

              const SizedBox(height: 25),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: onPressed,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                    ),
                    child: Text(
                      buttonText,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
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