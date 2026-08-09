import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'create_listing_page.dart';

class ProviderDashboard extends StatefulWidget {
 const ProviderDashboard({super.key});

@override
State<ProviderDashboard> createState() => _ProviderDashboardState();
}

class _ProviderDashboardState extends State<ProviderDashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9F4),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Row(
          children: [
            const Icon(
              Icons.local_florist,
              color: Color(0xFF7B4F35),
            ),
            const SizedBox(width: 10),
            const Text(
              'PetalBridge',
              style: TextStyle(
                color: Color(0xFF3E2A21),
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none,
              color: Color(0xFF3E2A21),
            ),
          ),
          const SizedBox(width: 10),
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: CircleAvatar(
              backgroundColor: const Color(0xFFE8F2E3),
              child: const Icon(
                Icons.person,
                color: Color(0xFF58734C),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 10),

                  const Text(
                    'Welcome back! 👋',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3E2A21),
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Turn your floral waste into something valuable.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF6D625D),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Main action card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(28),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F2E3),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final isSmall = constraints.maxWidth < 650;

                        final textSection = Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Have fresh floral waste?',
                              style: TextStyle(
                                fontSize: 25,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF3E2A21),
                              ),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'List your flowers and connect with businesses '
                              'that can give them a second life.',
                              style: TextStyle(
                                fontSize: 15,
                                height: 1.5,
                                color: Color(0xFF58734C),
                              ),
                            ),
                            const SizedBox(height: 20),
                            ElevatedButton.icon(
                              onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const CreateListingPage(),
    ),
  );
},
                              icon: const Icon(Icons.add),
                              label: const Padding(
                                padding: EdgeInsets.symmetric(
                                  vertical: 12,
                                ),
                                child: Text(
                                  'List New Flower Waste',
                                ),
                              ),
                            ),
                          ],
                        );

                        final iconSection = Container(
                          width: 110,
                          height: 110,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.75),
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(
                            Icons.eco,
                            size: 55,
                            color: Color(0xFF58734C),
                          ),
                        );

                        if (isSmall) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              iconSection,
                              const SizedBox(height: 20),
                              textSection,
                            ],
                          );
                        }

                        return Row(
                          children: [
                            Expanded(child: textSection),
                            const SizedBox(width: 30),
                            iconSection,
                          ],
                        );
                      },
                    ),
                  ),

                  const SizedBox(height: 35),

                  const Text(
                    'Your impact',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3E2A21),
                    ),
                  ),

                  const SizedBox(height: 18),

                  Wrap(
                    spacing: 18,
                    runSpacing: 18,
                    children: const [
                      ImpactCard(
                        icon: Icons.inventory_2_outlined,
                        value: '12',
                        label: 'Active listings',
                      ),
                      ImpactCard(
                        icon: Icons.scale_outlined,
                        value: '240 kg',
                        label: 'Waste diverted',
                      ),
                      ImpactCard(
                        icon: Icons.currency_rupee,
                        value: '₹8,400',
                        label: 'Value generated',
                      ),
                    ],
                  ),

                  const Text(
  'Incoming requests',
  style: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Color(0xFF3E2A21),
  ),
),

const SizedBox(height: 18),

StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
  stream: FirebaseFirestore.instance
      .collection('requests')
      .orderBy('createdAt', descending: true)
      .snapshots(),
  builder: (context, snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (snapshot.hasError) {
      return const Text(
        'Unable to load requests.',
        style: TextStyle(
          color: Color(0xFF6D625D),
        ),
      );
    }

    final requests = snapshot.data?.docs ?? [];

    if (requests.isEmpty) {
      return const Text(
        'No requests yet.',
        style: TextStyle(
          color: Color(0xFF6D625D),
        ),
      );
    }

    return Column(
      children: requests.map((doc) {
        final data = doc.data();

        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Card(
            elevation: 0,
            color: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
              side: const BorderSide(
                color: Color(0xFFE8DDD5),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  const Icon(
                    Icons.notifications_active_outlined,
                    color: Color(0xFF7B4F35),
                    size: 30,
                  ),
                  const SizedBox(width: 15),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          data['flower']?.toString() ?? 'Flower',
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF3E2A21),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          '${data['quantity'] ?? ''} • '
                          '${data['location'] ?? ''}',
                          style: const TextStyle(
                            color: Color(0xFF6D625D),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F2E3),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      data['status']?.toString() ?? 'pending',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF58734C),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  },
),

const SizedBox(height: 35),
                  const SizedBox(height: 35),

                  const Text(
                    'Recent listings',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3E2A21),
                    ),
                  ),

                  const SizedBox(height: 18),

                  const ListingCard(
                    flower: 'Marigold',
                    quantity: '80 kg',
                    status: 'Available',
                    icon: Icons.local_florist,
                  ),

                  const SizedBox(height: 12),

                  const ListingCard(
                    flower: 'Rose',
                    quantity: '25 kg',
                    status: 'Request received',
                    icon: Icons.spa_outlined,
                  ),

                  const SizedBox(height: 12),

                  const ListingCard(
                    flower: 'Jasmine',
                    quantity: '15 kg',
                    status: 'Collected',
                    icon: Icons.grass,
                  ),

                  const SizedBox(height: 30),

                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: const Color(0xFFE8DDD5),
                      ),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.lightbulb_outline,
                          color: Color(0xFFB17A2B),
                          size: 28,
                        ),
                        SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            'Tip: Fresh, clean and well-sorted flowers '
                            'usually have better reuse potential.',
                            style: TextStyle(
                              height: 1.4,
                              color: Color(0xFF6D625D),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ImpactCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const ImpactCard({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 250,
      child: Card(
        elevation: 0,
        color: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(
            color: Color(0xFFE8DDD5),
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: const Color(0xFFE8F2E3),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(
                  icon,
                  color: const Color(0xFF58734C),
                ),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3E2A21),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    label,
                    style: const TextStyle(
                      fontSize: 13,
                      color: Color(0xFF6D625D),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class ListingCard extends StatelessWidget {
  final String flower;
  final String quantity;
  final String status;
  final IconData icon;

  const ListingCard({
    super.key,
    required this.flower,
    required this.quantity,
    required this.status,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(
          color: Color(0xFFE8DDD5),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Container(
              width: 52,
              height: 52,
              decoration: BoxDecoration(
                color: const Color(0xFFE8F2E3),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Icon(
                icon,
                color: const Color(0xFF58734C),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    flower,
                    style: const TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3E2A21),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    quantity,
                    style: const TextStyle(
                      color: Color(0xFF6D625D),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 7,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFE8F2E3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                status,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF58734C),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}