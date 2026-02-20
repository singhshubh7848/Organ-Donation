import 'package:flutter/material.dart';

class OrganRegistrationForm extends StatefulWidget {
  final String selectedOrgan;

  const OrganRegistrationForm({super.key, required this.selectedOrgan});

  @override
  State<OrganRegistrationForm> createState() => _OrganRegistrationFormState();
}

class _OrganRegistrationFormState extends State<OrganRegistrationForm> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final ageController = TextEditingController();
  final bloodController = TextEditingController();
  final phoneController = TextEditingController();
  final emergencyController = TextEditingController();
  final medicalHistoryController = TextEditingController();

  bool smokingHistory = false;
  bool previousSurgery = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2FBF6),
      appBar: AppBar(
        title: Text("${widget.selectedOrgan} Donation Form"),
        backgroundColor: const Color(0xFF1B5E20),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              // 💎 SELECTED ORGAN BANNER
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF1B5E20), Color(0xFF66BB6A)],
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  "Register as ${widget.selectedOrgan} Donor 💚",
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              _buildTextField("Full Name", nameController),
              _buildTextField("Age", ageController, isNumber: true),
              _buildTextField("Blood Group", bloodController),
              _buildTextField("Phone Number", phoneController, isNumber: true),
              _buildTextField("Emergency Contact", emergencyController),

              const SizedBox(height: 20),

              // 🧠 DYNAMIC MEDICAL SECTION (BASED ON ORGAN)
              _buildDynamicMedicalSection(),

              const SizedBox(height: 25),

              // 📤 DOCUMENT UPLOAD (Premium UI)
              Container(
                padding: const EdgeInsets.all(18),
                decoration: _cardDecoration(),
                child: Column(
                  children: const [
                    Icon(Icons.upload_file, size: 40, color: Colors.green),
                    SizedBox(height: 10),
                    Text(
                      "Upload Identity Document (Aadhaar / ID)",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // 🪪 REGISTER BUTTON (Luxury)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                              "${widget.selectedOrgan} Donor Registration Successful 💚"),
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF1B5E20),
                    padding: const EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                    elevation: 6,
                  ),
                  child: const Text(
                    "Complete Registration",
                    style:
                    TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 🔥 DYNAMIC SECTION (CORE LOGIC)
  Widget _buildDynamicMedicalSection() {
    String organ = widget.selectedOrgan;

    if (organ == "Lungs") {
      return Column(
        children: [
          _buildSwitchTile("Smoking History", smokingHistory,
                  (val) => setState(() => smokingHistory = val)),
          _buildSwitchTile("Previous Lung Surgery", previousSurgery,
                  (val) => setState(() => previousSurgery = val)),
        ],
      );
    } else if (organ == "Heart") {
      return _buildTextField(
          "Cardiac Medical History", medicalHistoryController);
    } else if (organ == "Corneas" || organ == "Eyes") {
      return _buildSwitchTile(
          "Vision Problems History", previousSurgery,
              (val) => setState(() => previousSurgery = val));
    } else {
      return _buildTextField(
          "General Medical History", medicalHistoryController);
    }
  }

  Widget _buildTextField(String label, TextEditingController controller,
      {bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        keyboardType:
        isNumber ? TextInputType.number : TextInputType.text,
        validator: (value) =>
        value == null || value.isEmpty ? "Required Field" : null,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }

  Widget _buildSwitchTile(
      String title, bool value, Function(bool) onChanged) {
    return SwitchListTile(
      title: Text(title),
      value: value,
      activeColor: Colors.green,
      onChanged: onChanged,
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      boxShadow: [
        BoxShadow(
          color: Colors.green.withOpacity(0.1),
          blurRadius: 15,
          offset: const Offset(0, 6),
        ),
      ],
    );
  }
}