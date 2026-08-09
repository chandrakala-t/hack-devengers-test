import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class CreateListingPage extends StatefulWidget {
  const CreateListingPage({super.key});

  @override
  State<CreateListingPage> createState() => _CreateListingPageState();
}

class _CreateListingPageState extends State<CreateListingPage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController _flowerTypeController =
      TextEditingController();

  final TextEditingController _quantityController =
      TextEditingController();

  final TextEditingController _locationController =
      TextEditingController();

  final TextEditingController _priceController =
      TextEditingController();

  final TextEditingController _notesController =
      TextEditingController();

  DateTime? _availableDate;

  String _selectedFlowerType = 'Marigold';

  final List<String> _flowerTypes = [
    'Marigold',
    'Rose',
    'Jasmine',
    'Lotus',
    'Chrysanthemum',
    'Mixed flowers',
    'Other',
  ];

  @override
  void dispose() {
    _flowerTypeController.dispose();
    _quantityController.dispose();
    _locationController.dispose();
    _priceController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final DateTime now = DateTime.now();

    final DateTime? selectedDate = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: now,
      lastDate: DateTime(now.year + 1),
    );

    if (selectedDate != null) {
      setState(() {
        _availableDate = selectedDate;
      });
    }
  }
Future<void> _publishListing() async {
  if (!_formKey.currentState!.validate()) {
    return;
  }

  if (_availableDate == null) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Please select an available date.'),
      ),
    );
    return;
  }

  try {
    await FirebaseFirestore.instance.collection('listings').add({
      'flowerType': _selectedFlowerType,
      'quantity': double.parse(_quantityController.text.trim()),
      'location': _locationController.text.trim(),
      'availableDate': Timestamp.fromDate(_availableDate!),
      'pricePerKg': double.parse(_priceController.text.trim()),
      'notes': _notesController.text.trim(),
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
              Text('Listing published!'),
            ],
          ),
          content: const Text(
            'Your flower waste listing has been successfully saved. '
            'Buyers can now discover it.',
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
        content: Text('Failed to publish listing: $e'),
      ),
    );
  }
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFF9F4),
      appBar: AppBar(
        backgroundColor: Colors.white,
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
          'List Flower Waste',
          style: TextStyle(
            color: Color(0xFF3E2A21),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 750,
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 15),

                    const Text(
                      'Create a new listing',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF3E2A21),
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Tell buyers what floral waste you have available.',
                      style: TextStyle(
                        fontSize: 16,
                        color: Color(0xFF6D625D),
                      ),
                    ),

                    const SizedBox(height: 30),

                    _buildSectionTitle(
                      '1. Flower information',
                      Icons.local_florist,
                    ),

                    const SizedBox(height: 15),

                    DropdownButtonFormField<String>(
                      initialValue: _selectedFlowerType,
                      decoration: _inputDecoration(
                        label: 'Flower type',
                        hint: 'Select flower type',
                        icon: Icons.spa_outlined,
                      ),
                      items: _flowerTypes.map((flower) {
                        return DropdownMenuItem(
                          value: flower,
                          child: Text(flower),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            _selectedFlowerType = value;
                            _flowerTypeController.text = value;
                          });
                        }
                      },
                    ),

                    const SizedBox(height: 18),

                    TextFormField(
                      controller: _quantityController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: _inputDecoration(
                        label: 'Quantity',
                        hint: 'Example: 50',
                        icon: Icons.scale_outlined,
                        suffixText: 'kg',
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter the quantity.';
                        }

                        final quantity = double.tryParse(value);

                        if (quantity == null || quantity <= 0) {
                          return 'Enter a valid quantity.';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 30),

                    _buildSectionTitle(
                      '2. Pickup information',
                      Icons.location_on_outlined,
                    ),

                    const SizedBox(height: 15),

                    TextFormField(
                      controller: _locationController,
                      decoration: _inputDecoration(
                        label: 'Pickup location',
                        hint: 'Example: Indiranagar, Bengaluru',
                        icon: Icons.location_on_outlined,
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter the pickup location.';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 18),

                    InkWell(
                      onTap: _selectDate,
                      borderRadius: BorderRadius.circular(14),
                      child: InputDecorator(
                        decoration: _inputDecoration(
                          label: 'Available date',
                          hint: 'Select a date',
                          icon: Icons.calendar_today_outlined,
                        ),
                        child: Text(
                          _availableDate == null
                              ? 'Select a date'
                              : '${_availableDate!.day.toString().padLeft(2, '0')}/'
                                  '${_availableDate!.month.toString().padLeft(2, '0')}/'
                                  '${_availableDate!.year}',
                          style: TextStyle(
                            color: _availableDate == null
                                ? const Color(0xFF8A817C)
                                : const Color(0xFF3E2A21),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),

                    _buildSectionTitle(
                      '3. Pricing',
                      Icons.currency_rupee,
                    ),

                    const SizedBox(height: 15),

                    TextFormField(
                      controller: _priceController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      decoration: _inputDecoration(
                        label: 'Expected price',
                        hint: 'Example: 20',
                        icon: Icons.currency_rupee,
                        suffixText: 'per kg',
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter an expected price.';
                        }

                        final price = double.tryParse(value);

                        if (price == null || price < 0) {
                          return 'Enter a valid price.';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 30),

                    _buildSectionTitle(
                      '4. Additional information',
                      Icons.notes_outlined,
                    ),

                    const SizedBox(height: 15),

                    TextFormField(
                      controller: _notesController,
                      maxLines: 5,
                      decoration: _inputDecoration(
                        label: 'Notes',
                        hint:
                            'Example: Fresh marigold flowers collected after '
                            'a wedding ceremony.',
                        icon: Icons.notes_outlined,
                      ),
                    ),

                    const SizedBox(height: 35),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE8F2E3),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.info_outline,
                            color: Color(0xFF58734C),
                          ),
                          SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Accurate quantity, location and availability '
                              'information helps buyers find suitable '
                              'flower waste.',
                              style: TextStyle(
                                height: 1.4,
                                color: Color(0xFF58734C),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _publishListing,
                        icon: const Icon(Icons.publish),
                        label: const Padding(
                          padding: EdgeInsets.symmetric(
                            vertical: 15,
                          ),
                          child: Text(
                            'Publish Listing',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, IconData icon) {
    return Row(
      children: [
        Icon(
          icon,
          color: const Color(0xFF7B4F35),
        ),
        const SizedBox(width: 10),
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF3E2A21),
          ),
        ),
      ],
    );
  }

  InputDecoration _inputDecoration({
    required String label,
    required String hint,
    required IconData icon,
    String? suffixText,
  }) {
    return InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(
        icon,
        color: const Color(0xFF7B4F35),
      ),
      suffixText: suffixText,
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: Color(0xFFE8DDD5),
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: Color(0xFFE8DDD5),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: Color(0xFF7B4F35),
          width: 1.5,
        ),
      ),
    );
  }
}