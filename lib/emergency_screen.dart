import 'package:flutter/material.dart';

class EmergencyScreen extends StatefulWidget {
  const EmergencyScreen({super.key});

  @override
  State<EmergencyScreen> createState() => _EmergencyScreenState();
}

class _EmergencyScreenState extends State<EmergencyScreen>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  String selectedFilter = "All";

  final List<Map<String, dynamic>> requests = [
    {
      "organ": "Heart",
      "patient": "Female, 21yr",
      "hospital": "AIIMS Hospital",
      "distance": "2.3 Km",
      "urgency": "Critical",
    },
    {
      "organ": "Kidney",
      "patient": "Male, 35yr",
      "hospital": "Apollo Hospital",
      "distance": "4.1 Km",
      "urgency": "Medium",
    },
    {
      "organ": "Liver",
      "patient": "Female, 42yr",
      "hospital": "Fortis Hospital",
      "distance": "6.0 Km",
      "urgency": "Critical",
    },
    {
      "organ": "Cornea",
      "patient": "Male, 19yr",
      "hospital": "City Eye Hospital",
      "distance": "3.5 Km",
      "urgency": "Stable",
    },
  ];

  final List<String> filters = [
    "All",
    "Heart",
    "Kidney",
    "Liver",
    "Cornea",
  ];

  @override
  void initState() {
    _tabController = TabController(length: 2, vsync: this);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2FBF6),
      body: SafeArea(
        child: Column(
          children: [

            // 🔴 GRADIENT HEADER (Inspired from your UI image)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFF1B5E20), Color(0xFF66BB6A)],
                ),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(24),
                ),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Emergency Requests",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Nearby hospitals requesting urgent organ donations",
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // 🧭 TABS (Option B)
            TabBar(
              controller: _tabController,
              labelColor: const Color(0xFF1B5E20),
              unselectedLabelColor: Colors.grey,
              indicatorColor: const Color(0xFF1B5E20),
              tabs: const [
                Tab(text: "Nearby Requests"),
                Tab(text: "My Responses"),
              ],
            ),

            const SizedBox(height: 10),

            // 🫀 FILTER CHIPS (Premium Feature)
            SizedBox(
              height: 45,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: filters.length,
                itemBuilder: (context, index) {
                  final filter = filters[index];
                  final isSelected = selectedFilter == filter;

                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(filter),
                      selected: isSelected,
                      selectedColor: const Color(0xFF1B5E20),
                      labelStyle: TextStyle(
                        color: isSelected ? Colors.white : Colors.black,
                      ),
                      onSelected: (_) {
                        setState(() {
                          selectedFilter = filter;
                        });
                      },
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 10),

            // 📋 TAB VIEW CONTENT
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  _buildRequestList(),
                  _buildMyResponses(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRequestList() {
    final filtered = selectedFilter == "All"
        ? requests
        : requests.where((r) => r["organ"] == selectedFilter).toList();

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        final req = filtered[index];
        return _requestCard(req);
      },
    );
  }

  Widget _requestCard(Map<String, dynamic> req) {
    Color urgencyColor;
    if (req["urgency"] == "Critical") {
      urgencyColor = Colors.red;
    } else if (req["urgency"] == "Medium") {
      urgencyColor = Colors.orange;
    } else {
      urgencyColor = Colors.green;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // 🫀 ORGAN + URGENCY
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                "${req["organ"]} Required",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B5E20),
                ),
              ),
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: urgencyColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  req["urgency"],
                  style: TextStyle(
                    color: urgencyColor,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),
          Text(req["patient"], style: const TextStyle(fontSize: 14)),
          Text("🏥 ${req["hospital"]}"),
          Text("📍 Distance: ${req["distance"]}"),

          const SizedBox(height: 12),

          // 🔥 ACTION BUTTONS
          Row(
            children: [
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content:
                        Text("Donation Response Sent to Hospital 💚"),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1B5E20),
                  ),
                  child: const Text("Accept"),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton(
                  onPressed: () {},
                  child: const Text("Decline"),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMyResponses() {
    return const Center(
      child: Text(
        "No donation responses yet",
        style: TextStyle(fontSize: 16, color: Colors.grey),
      ),
    );
  }
}