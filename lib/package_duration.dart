import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'order_summary.dart';

class PackageDuration extends StatelessWidget {
  const PackageDuration({
    super.key,
    required this.name,
    required this.sessionPrice,
  });

  final String name;
  final int sessionPrice;

  String _formatRupiah(int number) {
    return "Rp ${NumberFormat.decimalPattern('id_ID').format(number)}";
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> durationOptions = [
      {
        "title": "1 Hour",
        "desc": "Perfect for a quick session",
        "price": sessionPrice * 1,
      },
      {
        "title": "2 Hours",
        "desc": "Best value for groups",
        "price": sessionPrice * 2,
      },
      {
        "title": "3 Hours",
        "desc": "Great for a friendly match",
        "price": sessionPrice * 3,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          name,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        backgroundColor: Colors.white,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: durationOptions.length,
        itemBuilder: (context, index) {
          final duration = durationOptions[index];

          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => OrderSummary(
                    courtName: name,
                    duration: duration["title"]!,

                    sessionPrice: duration["price"]!,
                  ),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300, width: 1),
                borderRadius: BorderRadius.circular(12),
                color: Colors.white,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        duration["title"]!,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        duration["desc"]!,
                        style: TextStyle(fontSize: 14, color: Colors.grey[600]),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        _formatRupiah(duration["price"]!),
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        "per session",
                        style: TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
