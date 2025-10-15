import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lapangan/package_duration.dart';

class Court {
  final String name;
  final String type;
  final int sessionPrice;
  final String imageasset;
  final double rating;
  bool isLoved;

  Court({
    required this.name,
    required this.type,
    required this.sessionPrice,
    required this.imageasset,
    required this.rating,
    this.isLoved = false,
  });
}

final List<Court> courtsData = [
  Court(
    name: "Futsal Court A",
    type: "Indoor • Synthetic Floor",
    sessionPrice: 50000,
    imageasset: "assets/images/futsal.png",
    rating: 4.6,
  ),
  Court(
    name: "Basketball Court B",
    type: "Outdoor • Premium Floor",
    sessionPrice: 75000,
    imageasset: "assets/images/basketball.png",
    rating: 4.7,
  ),
  Court(
    name: "Badminton Court C",
    type: "Indoor • Wooden Floor",
    sessionPrice: 45000,
    imageasset: "assets/images/badminton.png",
    rating: 4.9,
  ),
  Court(
    name: "Tennis Court D",
    type: "Outdoor • Hard Surface",
    sessionPrice: 80000,
    imageasset: "assets/images/tenis.png",
    rating: 4.6,
  ),
  Court(
    name: "Volleyball Court E",
    type: "Indoor • Synthetic Floor",
    sessionPrice: 60000,
    imageasset: "assets/images/volleyball.png",
    rating: 4.5,
  ),
];

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final List<Court> courtsInState = List.from(courtsData);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Sports Courts"),
        backgroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: courtsInState.length,
        itemBuilder: (context, index) {
          final court = courtsInState[index];
          return Card(
            margin: const EdgeInsets.all(12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 4,
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image.asset(
                  court.imageasset,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        court.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        court.type,
                        style: GoogleFonts.poppins(color: Colors.grey[600]),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "Rp ${court.sessionPrice.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (match) => '${match[1]}.')}/hour",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors.amber,
                                size: 20,
                              ),
                              const SizedBox(width: 4),
                              Text("${court.rating}"),
                            ],
                          ),
                          Row(
                            children: [
                              IconButton(
                                icon: Icon(
                                  court.isLoved
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: court.isLoved
                                      ? Colors.redAccent
                                      : Colors.grey,
                                ),
                                onPressed: () {
                                  setState(() {
                                    court.isLoved = !court.isLoved;
                                  });
                                },
                              ),
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => PackageDuration(
                                        name: court.name,
                                        sessionPrice: court.sessionPrice,
                                      ),
                                    ),
                                  );
                                },
                                borderRadius: BorderRadius.circular(8),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                    vertical: 10,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.black,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Text(
                                    "Select",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
