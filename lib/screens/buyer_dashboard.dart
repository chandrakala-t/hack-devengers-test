import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BuyerDashboard extends StatefulWidget {
  const BuyerDashboard({super.key});

  @override
  State<BuyerDashboard> createState() => _BuyerDashboardState();
}

class _BuyerDashboardState extends State<BuyerDashboard> {
  final TextEditingController _searchController = TextEditingController();

  String _selectedFilter = 'All';

  Stream<QuerySnapshot<Map<String, dynamic>>> get _listingStream {
  return FirebaseFirestore.instance
      .collection('listings')
      .orderBy('createdAt', descending: true)
      .snapshots();
}



  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
List<FlowerListing> _filterListings(
  List<FlowerListing> listings,
) {
  final query = _searchController.text.toLowerCase().trim();

  return listings.where((listing) {
    final matchesSearch =
        listing.flower.toLowerCase().contains(query) ||
        listing.location.toLowerCase().contains(query) ||
        listing.provider.toLowerCase().contains(query);

    final matchesFilter =
        _selectedFilter == 'All' ||
        listing.category == _selectedFilter;

    return matchesSearch && matchesFilter;
  }).toList();
}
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
                Icons.business,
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
                    'Find flower waste 🌸',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF3E2A21),
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Discover floral waste that can become your next raw material.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Color(0xFF6D625D),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Search box
                  TextField(
                    controller: _searchController,
                    onChanged: (_) {
                      setState(() {});
                    },
                    decoration: InputDecoration(
                      hintText: 'Search flower, location or provider...',
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Color(0xFF7B4F35),
                      ),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              onPressed: () {
                                _searchController.clear();
                                setState(() {});
                              },
                              icon: const Icon(Icons.clear),
                            )
                          : null,
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(
                          color: Color(0xFFE8DDD5),
                        ),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: const BorderSide(
                          color: Color(0xFFE8DDD5),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Filters
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildFilterChip('All'),
                        _buildFilterChip('Marigold'),
                        _buildFilterChip('Rose'),
                        _buildFilterChip('Jasmine'),
                        _buildFilterChip('Mixed'),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Smart match banner
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE8F2E3),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Row(
                      children: [
                        Icon(
                          Icons.auto_awesome,
                          size: 32,
                          color: Color(0xFF58734C),
                        ),
                        SizedBox(width: 15),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Smart Match',
                                style: TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF3E2A21),
                                ),
                              ),
                              SizedBox(height: 5),
                              Text(
                                'We highlight listings that may best match '
                                'your requirements.',
                                style: TextStyle(
                                  height: 1.4,
                                  color: Color(0xFF58734C),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Available listings',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF3E2A21),
                        ),
                      ),
                      const Text(
  'Live from Firebase',
  style: TextStyle(
    color: Color(0xFF6D625D),
  ),
),
                    ],
                  ),

                  const SizedBox(height: 18),

                 StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
  stream: _listingStream,
  builder: (context, snapshot) {
    if (snapshot.connectionState == ConnectionState.waiting) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(40),
          child: CircularProgressIndicator(),
        ),
      );
    }

    if (snapshot.hasError) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(40),
          child: Text(
            'Unable to load listings.',
            style: TextStyle(
              color: Color(0xFF6D625D),
            ),
          ),
        ),
      );
    }

    final listings = snapshot.data?.docs.map((doc) {
      final data = doc.data();

      return FlowerListing(
        flower: data['flowerType']?.toString() ?? 'Unknown',
        quantity: '${data['quantity'] ?? 0} kg',
        location: data['location']?.toString() ?? 'Unknown',
        price: '₹${data['pricePerKg'] ?? 0}/kg',
        provider: 'Flower waste provider',
        category: data['flowerType']?.toString() ?? 'Other',
        icon: Icons.local_florist,
        matchScore: 95,
      );
    }).toList() ?? [];

    final filteredListings = _filterListings(listings);

    if (filteredListings.isEmpty) {
      return _buildEmptyState();
    }

    return Column(
      children: filteredListings.map(
        (listing) => Padding(
          padding: const EdgeInsets.only(bottom: 15),
          child: ListingResultCard(
            listing: listing,
            onPressed: () {
              _showListingDetails(listing);
            },
          ),
        ),
      ).toList(),
    );
  },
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

  Widget _buildFilterChip(String label) {
    final selected = _selectedFilter == label;

    return Padding(
      padding: const EdgeInsets.only(right: 10),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) {
          setState(() {
            _selectedFilter = label;
          });
        },
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(40),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFE8DDD5),
        ),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.search_off,
            size: 50,
            color: Color(0xFF8A817C),
          ),
          SizedBox(height: 15),
          Text(
            'No matching listings found.',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Color(0xFF3E2A21),
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Try a different search or filter.',
            style: TextStyle(
              color: Color(0xFF6D625D),
            ),
          ),
        ],
      ),
    );
  }

  void _showListingDetails(FlowerListing listing) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8F2E3),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Icon(
                        listing.icon,
                        size: 32,
                        color: const Color(0xFF58734C),
                      ),
                    ),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            listing.flower,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF3E2A21),
                            ),
                          ),
                          Text(
                            '${listing.matchScore}% smart match',
                            style: const TextStyle(
                              color: Color(0xFF58734C),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                _detailRow(
                  Icons.scale_outlined,
                  'Quantity',
                  listing.quantity,
                ),
                _detailRow(
                  Icons.location_on_outlined,
                  'Location',
                  listing.location,
                ),
                _detailRow(
                  Icons.currency_rupee,
                  'Expected price',
                  listing.price,
                ),
                _detailRow(
                  Icons.storefront_outlined,
                  'Source',
                  listing.provider,
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                      _showRequestConfirmation(listing);
                    },
                    icon: const Icon(Icons.send),
                    label: const Padding(
                      padding: EdgeInsets.symmetric(vertical: 14),
                      child: Text(
                        'Request this flower waste',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _detailRow(
    IconData icon,
    String label,
    String value,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Row(
        children: [
          Icon(
            icon,
            color: const Color(0xFF7B4F35),
          ),
          const SizedBox(width: 12),
          Text(
            '$label: ',
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: Color(0xFF3E2A21),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                color: Color(0xFF6D625D),
              ),
            ),
          ),
        ],
      ),
    );
  }
Future<void> _showRequestConfirmation(FlowerListing listing) async {
  try {
    await FirebaseFirestore.instance.collection('requests').add({
      'flower': listing.flower,
      'quantity': listing.quantity,
      'location': listing.location,
      'price': listing.price,
      'provider': listing.provider,
      'status': 'pending',
      'createdAt': FieldValue.serverTimestamp(),
    });

    if (!mounted) return;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Row(
            children: [
              Icon(
                Icons.check_circle,
                color: Color(0xFF58734C),
              ),
              SizedBox(width: 10),
              Text('Request sent'),
            ],
          ),
          content: Text(
            'Your request for ${listing.quantity} of '
            '${listing.flower} has been sent successfully.',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Done'),
            ),
          ],
        );
      },
    );
  } catch (e) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Failed to send request: $e'),
      ),
    );
  }
}
}

class FlowerListing {
  final String flower;
  final String quantity;
  final String location;
  final String price;
  final String provider;
  final String category;
  final IconData icon;
  final int matchScore;

  const FlowerListing({
    required this.flower,
    required this.quantity,
    required this.location,
    required this.price,
    required this.provider,
    required this.category,
    required this.icon,
    required this.matchScore,
  });
}

class ListingResultCard extends StatelessWidget {
  final FlowerListing listing;
  final VoidCallback onPressed;

  const ListingResultCard({
    super.key,
    required this.listing,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(
          color: Color(0xFFE8DDD5),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 58,
                  height: 58,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F2E3),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    listing.icon,
                    size: 30,
                    color: const Color(0xFF58734C),
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        listing.flower,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF3E2A21),
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        listing.provider,
                        style: const TextStyle(
                          color: Color(0xFF6D625D),
                        ),
                      ),
                    ],
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F2E3),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${listing.matchScore}% match',
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF58734C),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            Row(
              children: [
                Expanded(
                  child: _InfoItem(
                    icon: Icons.scale_outlined,
                    label: listing.quantity,
                  ),
                ),
                Expanded(
                  child: _InfoItem(
                    icon: Icons.location_on_outlined,
                    label: listing.location,
                  ),
                ),
                Expanded(
                  child: _InfoItem(
                    icon: Icons.currency_rupee,
                    label: listing.price,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: onPressed,
                child: const Padding(
                  padding: EdgeInsets.symmetric(vertical: 11),
                  child: Text('View details'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoItem extends StatelessWidget {
  final IconData icon;
  final String label;

  const _InfoItem({
    required this.icon,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: const Color(0xFF7B4F35),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF6D625D),
            ),
          ),
        ),
      ],
    );
  }
}