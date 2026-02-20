import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'organ_registration_form.dart';

class OrganDonationScreen extends StatelessWidget {
  const OrganDonationScreen({super.key});

  final List<Map<String, dynamic>> organs = const [
    {"name": "Heart", "icon": FontAwesomeIcons.heart, "color": Colors.red},
    {"name": "Kidneys", "icon": FontAwesomeIcons.kitMedical, "color": Colors.purple},
    {"name": "Liver", "icon": FontAwesomeIcons.dna, "color": Colors.orange},
    {"name": "Lungs", "icon": FontAwesomeIcons.lungs, "color": Colors.blue},
    {"name": "Corneas", "icon": FontAwesomeIcons.eye, "color": Colors.teal},
    {"name": "Pancreas", "icon": FontAwesomeIcons.vial, "color": Colors.green},
    {"name": "Intestine", "icon": FontAwesomeIcons.bacteria, "color": Colors.brown},
    {"name": "Skin", "icon": FontAwesomeIcons.handHoldingMedical, "color": Colors.pink},
    {"name": "Bone", "icon": FontAwesomeIcons.bone, "color": Colors.indigo},
    {"name": "Eyes", "icon": FontAwesomeIcons.eyeDropper, "color": Colors.cyan},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2FBF6),
      appBar: AppBar(
        title: const Text("Organ Donation"),
        backgroundColor: const Color(0xFF1B5E20),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // 💎 LUXURY BANNER
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1B5E20), Color(0xFF66BB6A)],
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.green.withOpacity(0.3),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Donate Organs, Save Lives 💚",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  "Choose an organ to donate and become a life saver.",
                  style: TextStyle(color: Colors.white70, fontSize: 15),
                ),
              ],
            ),
          ),

          // 🫀 SECTION TITLE
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              "Choose Organ to Donate",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1B5E20),
              ),
            ),
          ),

          const SizedBox(height: 16),

          // 🔥 HORIZONTAL PREMIUM ORGAN CARDS
          SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: organs.length,
              itemBuilder: (context, index) {
                final organ = organs[index];
                return _buildOrganCard(context, organ);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrganCard(BuildContext context, Map<String, dynamic> organ) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => OrganRegistrationForm(
              selectedOrgan: organ["name"],
            ),
          ),
        );
      },
      child: Container(
        width: 150,
        margin: const EdgeInsets.only(right: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: organ["color"].withOpacity(0.25),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FaIcon(
              organ["icon"],
              size: 40,
              color: organ["color"],
            ),
            const SizedBox(height: 15),
            Text(
              organ["name"],
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1B5E20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}