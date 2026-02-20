import 'package:flutter/material.dart';
import 'article_detail_screen.dart';
import 'organ_donation_screen.dart';
import 'emergency_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // 📰 KEEPING YOUR EXISTING ARTICLES (UNCHANGED)
  static const List<Map<String, String>> newsList = [
    {
      "title": "India Reports Rise in Organ Transplant Success Rate",
      "desc": "Medical advancements are improving transplant survival rates across major hospitals.",
      "image": "assets/images/news1.png",
      "category": "Medical",
      "source": "Health News",
      "link": "https://www.notto.mohfw.gov.in/"
    },
    {
      "title": "One Organ Donor Can Save Up To 8 Lives",
      "desc": "Doctors emphasize the life-saving impact of organ donation awareness.",
      "image": "assets/images/news2.png",
      "category": "Awareness",
      "source": "WHO",
      "link" : "https://www.organdonor.gov/learn/organ-donation-statistics"
    },
    {
      "title": "AI Helping in Faster Organ Matching",
      "desc": "Artificial Intelligence is now assisting doctors in finding organ matches quicker.",
      "image": "assets/images/news3.png",
      "category": "Innovation",
      "source": "Medical Tech",
      "link" : "https://www.ncbi.nlm.nih.gov/pmc/articles/PMC8075781/"
    },
    {
      "title": "Youth Awareness Campaign Boosts Organ Donation Registrations",
      "desc": "Campaigns in colleges are increasing donor registrations significantly.",
      "image": "assets/images/news4.png",
      "category": "Campaign",
      "source": "Public Health",
      "link" :"https://www.who.int/campaigns/world-patient-safety-day/2023"
    },
    {
      "title": "Doctors Urge Citizens to Carry Donor Cards",
      "desc": "Health experts recommend donor cards for quicker emergency decisions.",
      "image": "assets/images/news5.png",
      "category": "Healthcare",
      "source": "Doctors",
      "link" :"https://www.nhsbt.nhs.uk/organ-donation/"
    },
    {
      "title": "Heart Transplant Saves 12-Year-Old Child",
      "desc": "A successful heart transplant gave a new life to a young patient.",
      "image": "assets/images/news6.png",
      "category": "Transplant",
      "source": "Hospital",
      "link" : "https://www.mayoclinic.org/tests-procedures/heart-transplant/about/pac-20384750"
    },
    {
      "title": "Green Corridors Help Save Critical Patients",
      "desc": "Rapid transport systems are improving organ delivery success rates.",
      "image": "assets/images/news7.png",
      "category": "Emergency",
      "source": "Medical System",
      "link" : "https://www.thehindu.com/news/national/green-corridor-organ-transport-india"
    },
    {
      "title": "Kidney Donation Awareness Rising in Urban India",
      "desc": "Urban hospitals report higher voluntary kidney donations.",
      "image": "assets/images/news8.png",
      "category": "Donation",
      "source": "Health Report",
      "link" : "https://www.kidney.org/transplantation/livingdonors"
    },
    {
      "title": "Medical Students Lead Organ Donation Drives",
      "desc": "Students are organizing awareness events in medical colleges.",
      "image": "assets/images/news9.png",
      "category": "Awareness",
      "source": "Education",
      "link" : "https://www.mohanfoundation.org/organ-donation-awareness.asp"
    },
    {
      "title": "Liver Transplant Technology Improving Globally",
      "desc": "New surgical methods are making liver transplants safer.",
      "image": "assets/images/news10.png",
      "category": "Research",
      "source": "Global Health",
      "link" : "https://www.mayoclinic.org/tests-procedures/liver-transplant/about/pac-20384842"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2FBF6),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [

              _buildBenefitsBanner(),
              _buildServicesRow(),
              _buildRegisterDonorSection(context),

              const Padding(
                padding: EdgeInsets.fromLTRB(16, 20, 16, 10),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "Latest Medical Articles",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1B5E20),
                    ),
                  ),
                ),
              ),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: newsList.length,
                itemBuilder: (context, index) {
                  final news = newsList[index];
                  return _buildNewsCard(context, news);
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),

      // 🧭 BOTTOM NAV (ONLY FIXED - SIMPLE NAVIGATOR.PUSH)
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: const Color(0xFF2E7D32),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const EmergencyScreen(),
            ),
          );
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.warning),
            label: 'Emergency',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.account_circle),
            label: 'Profile',
          ),
        ],
      ),
    );
  }

  Widget _buildBenefitsBanner() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF2E7D32), Color(0xFF66BB6A)],
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Save Lives with Donation 💚",
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              "Register as a donor and help patients in need of blood and organs.",
              style: TextStyle(color: Colors.white, fontSize: 14),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildServicesRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: const [
          _ServiceIcon(icon: Icons.emergency, label: "Emergency"),
          _ServiceIcon(icon: Icons.volunteer_activism, label: "Donate"),
          _ServiceIcon(icon: Icons.menu_book, label: "Educate"),
        ],
      ),
    );
  }

  Widget _buildRegisterDonorSection(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Register Yourself as a Donor",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1B5E20),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    _showComingSoon(context, "Blood Donation Page");
                  },
                  child: _donorCard(
                    icon: Icons.bloodtype,
                    title: "Blood Donation",
                    color: Colors.red,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => OrganDonationScreen()),
                    );
                  },
                  child: _donorCard(
                    icon: Icons.favorite,
                    title: "Organ Donation",
                    color: Colors.green,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _donorCard({required IconData icon, required String title, required Color color}) {
    return Container(
      height: 130,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.15),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 40, color: color),
          const SizedBox(height: 10),
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNewsCard(BuildContext context, Map<String, String> news) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ArticleDetailScreen(news: news),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: Colors.green.withOpacity(0.08),
              blurRadius: 15,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
              child: Image.asset(
                news["image"]!,
                height: 180,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                news["title"]!,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B5E20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showComingSoon(BuildContext context, String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("$title - Coming Soon")),
    );
  }
}

class _ServiceIcon extends StatelessWidget {
  final IconData icon;
  final String label;

  const _ServiceIcon({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircleAvatar(
          radius: 26,
          backgroundColor: Colors.green.withOpacity(0.15),
          child: Icon(icon, color: Colors.green),
        ),
        const SizedBox(height: 6),
        Text(label, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}