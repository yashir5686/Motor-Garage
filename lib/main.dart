import 'package:flutter/material.dart';

void main() {
  runApp(MotorGarageApp());
}

/// Root app
class MotorGarageApp extends StatelessWidget {
  const MotorGarageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Motor Garage',
      theme: ThemeData(
        primaryColor: Colors.red.shade700,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red.shade700),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red.shade700,
            minimumSize: const Size.fromHeight(50),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
        ),
        textTheme: TextTheme(
          headlineSmall: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black87,
          ),
          titleMedium: TextStyle(color: Colors.black54),
        ),
      ),
      home: MainNavigationScreen(),
    );
  }
}

/// --------------------------
/// MODELS & DUMMY DATA
/// --------------------------

class Service {
  final String name;
  final String description;
  final String image;
  final double price;

  Service({
    required this.name,
    required this.description,
    required this.image,
    required this.price,
  });
}

final List<Service> services = [
  Service(
    name: "Oil Change",
    description: "Keep your engine healthy with our premium oil service.",
    image: "https://cdn-icons-png.flaticon.com/512/743/743007.png",
    price: 49.99,
  ),
  Service(
    name: "Brake Check",
    description: "Safety first! Let’s ensure your brakes are spotless.",
    image: "https://cdn-icons-png.flaticon.com/512/2583/2583078.png",
    price: 59.99,
  ),
  Service(
    name: "Engine Tune-Up",
    description: "Boost performance and mileage with an expert tune-up.",
    image: "https://cdn-icons-png.flaticon.com/512/595/595776.png",
    price: 89.99,
  ),
  Service(
    name: "Car Wash",
    description: "Exterior wash and interior cleaning that shine bright.",
    image: "https://cdn-icons-png.flaticon.com/512/2883/2883672.png",
    price: 24.99,
  ),
  Service(
    name: "On-Road Assistance",
    description: "Stranded? We’ll come fix you up wherever you are.",
    image: "https://cdn-icons-png.flaticon.com/512/3468/3468264.png",
    price: 69.99,
  ),
  Service(
    name: "Tow Truck",
    description: "Need a lift? We’ll tow your vehicle safely.",
    image: "https://cdn-icons-png.flaticon.com/512/1426/1426902.png",
    price: 99.99,
  ),
];

/// --------------------------
/// MAIN NAVIGATION
/// --------------------------

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    ServiceListScreen(),
    BookingOptionsScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.red.shade700,
        unselectedItemColor: Colors.grey,
        onTap: (index) => setState(() => _selectedIndex = index),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.book_online),
            label: "Bookings",
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}

/// --------------------------
/// SERVICE LIST + DETAIL
/// --------------------------

class ServiceListScreen extends StatelessWidget {
  const ServiceListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            backgroundColor: Colors.red.shade700,
            title: const Text("Motor Garage"),
            centerTitle: true,
          ),
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate((context, index) {
                final service = services[index];
                return GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BookingForm(service: service),
                      ),
                    );
                  },
                  child: ServiceCard(service: service),
                );
              }, childCount: services.length),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.82,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ServiceCard extends StatelessWidget {
  final Service service;
  const ServiceCard({super.key, required this.service});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shadowColor: Colors.black26,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Expanded(child: Image.network(service.image, fit: BoxFit.contain)),
            const SizedBox(height: 8),
            Text(
              service.name,
              style: Theme.of(
                context,
              ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              "\$${service.price.toStringAsFixed(2)}",
              style: TextStyle(color: Colors.red.shade700),
            ),
          ],
        ),
      ),
    );
  }
}

/// --------------------------
/// BOOKING FORM
/// --------------------------

class BookingForm extends StatefulWidget {
  final Service service;
  const BookingForm({super.key, required this.service});

  @override
  State<BookingForm> createState() => _BookingFormState();
}

class _BookingFormState extends State<BookingForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _vehicleModelCtrl = TextEditingController();
  final _locationCtrl = TextEditingController();
  final _problemCtrl = TextEditingController();

  DateTime? _selectedDate;

  bool get isTowOrRoadService =>
      widget.service.name.contains("Tow") ||
      widget.service.name.contains("Road");

  bool get isRegularGarageService =>
      !isTowOrRoadService && widget.service.name != "Car Wash";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Book: ${widget.service.name}")),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                SizedBox(
                  height: 130,
                  child: Image.network(
                    widget.service.image,
                    fit: BoxFit.contain,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  widget.service.description,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const Divider(height: 30),

                // Common fields
                TextFormField(
                  controller: _nameCtrl,
                  decoration: const InputDecoration(
                    labelText: "Customer Name",
                    border: OutlineInputBorder(),
                  ),
                  validator: (v) =>
                      (v == null || v.isEmpty) ? "Enter your name" : null,
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _phoneCtrl,
                  decoration: const InputDecoration(
                    labelText: "Phone Number",
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.phone,
                  validator: (v) => (v == null || v.isEmpty)
                      ? "Enter your phone number"
                      : null,
                ),
                const SizedBox(height: 16),

                // Extra fields depending on service
                if (isRegularGarageService)
                  Column(
                    children: [
                      TextFormField(
                        controller: _vehicleModelCtrl,
                        decoration: const InputDecoration(
                          labelText: "Vehicle Model",
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) => (v == null || v.isEmpty)
                            ? "Enter your vehicle model"
                            : null,
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),

                if (isTowOrRoadService)
                  Column(
                    children: [
                      TextFormField(
                        controller: _locationCtrl,
                        decoration: const InputDecoration(
                          labelText: "Current Location",
                          hintText: "Example: Main Street, LA",
                          border: OutlineInputBorder(),
                        ),
                        validator: (v) => (v == null || v.isEmpty)
                            ? "Enter your current location"
                            : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _problemCtrl,
                        maxLines: 2,
                        decoration: const InputDecoration(
                          labelText: "Describe the issue",
                          border: OutlineInputBorder(),
                        ),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),

                // Date selector
                Text(
                  "Select Service Date",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 14,
                          horizontal: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.grey[200],
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade400),
                        ),
                        child: Text(
                          _selectedDate == null
                              ? "No date chosen"
                              : "${_selectedDate!.toLocal()}".split(' ')[0],
                          style: TextStyle(
                            color: _selectedDate == null
                                ? Colors.grey
                                : Colors.black,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    SizedBox(
                      height: 48,
                      width: 130,
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.calendar_today),
                        label: const Text("Pick"),
                        onPressed: () async {
                          final date = await showDatePicker(
                            context: context,
                            initialDate: DateTime.now().add(
                              const Duration(days: 1),
                            ),
                            firstDate: DateTime.now(),
                            lastDate: DateTime(2100),
                          );
                          if (date != null) {
                            setState(() {
                              _selectedDate = date;
                            });
                          }
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 30),

                // Submit button
                ElevatedButton.icon(
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text("Submit Booking"),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  onPressed: () {
                    if (!_formKey.currentState!.validate()) return;
                    if (_selectedDate == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Please select a booking date first."),
                        ),
                      );
                      return;
                    }

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BookingConfirmationPage(
                          service: widget.service,
                          name: _nameCtrl.text,
                          phone: _phoneCtrl.text,
                          vehicleModel: _vehicleModelCtrl.text,
                          location: _locationCtrl.text,
                          problem: _problemCtrl.text,
                          date: _selectedDate!,
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class BookingConfirmationPage extends StatelessWidget {
  final Service service;
  final String name;
  final String phone;
  final String vehicleModel;
  final String location;
  final String problem;
  final DateTime date;

  const BookingConfirmationPage({super.key, 
    required this.service,
    required this.name,
    required this.phone,
    required this.vehicleModel,
    required this.location,
    required this.problem,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Booking Confirmed")),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 90),
              const SizedBox(height: 16),
              Text(
                "Your booking has been confirmed!",
                style: Theme.of(
                  context,
                ).textTheme.headlineSmall!.copyWith(color: Colors.green[800]),
              ),
              const Divider(height: 30),

              // Information summary (nice card)
              Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Service: ${service.name}",
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text("Customer: $name"),
                      Text("Phone: $phone"),
                      if (vehicleModel.isNotEmpty)
                        Text("Vehicle: $vehicleModel"),
                      if (location.isNotEmpty) Text("Location: $location"),
                      if (problem.isNotEmpty) Text("Issue: $problem"),
                      const SizedBox(height: 8),
                      Text("Date: ${date.toLocal()}".split(' ')[0]),
                      const SizedBox(height: 8),
                      Text("Price: \$${service.price.toStringAsFixed(2)}"),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              ElevatedButton.icon(
                icon: const Icon(Icons.home),
                label: const Text("Back to Home"),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                  backgroundColor: Colors.red.shade700,
                ),
                onPressed: () =>
                    Navigator.popUntil(context, (route) => route.isFirst),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// --------------------------
/// BOOKING OPTIONS
/// --------------------------

class BookingOptionsScreen extends StatelessWidget {
  const BookingOptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: const Text("Bookings")),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              BookingOptionCard(
                title: "Pre-Book Service",
                subtitle: "Reserve your garage services ahead of time.",
                icon: Icons.build_circle,
                color: Colors.orange,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const ServiceListScreen()),
                ),
              ),
              BookingOptionCard(
                title: "On-Road Assistance",
                subtitle: "Instant help when you face breakdowns.",
                icon: Icons.car_repair,
                color: Colors.green,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BookingForm(
                      service: services.firstWhere(
                        (s) => s.name == "On-Road Assistance",
                      ),
                    ),
                  ),
                ),
              ),
              BookingOptionCard(
                title: "Tow Truck Service",
                subtitle: "Book a tow truck instantly.",
                icon: Icons.local_shipping,
                color: Colors.blue,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BookingForm(
                      service: services.firstWhere(
                        (s) => s.name == "Tow Truck",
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

class BookingOptionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const BookingOptionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      margin: const EdgeInsets.only(bottom: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          vertical: 16,
          horizontal: 12,
        ),
        leading: CircleAvatar(
          radius: 28,
          backgroundColor: color.withOpacity(0.15),
          child: Icon(icon, size: 28, color: color),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 18),
        onTap: onTap,
      ),
    );
  }
}

/// --------------------------
/// PROFILE SCREEN (simple mock)
/// --------------------------

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(title: const Text("Profile")),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundImage: NetworkImage(
                  "https://cdn-icons-png.flaticon.com/512/149/149071.png",
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "John Mechanic",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              const SizedBox(height: 8),
              Text(
                "john@motorgarage.com",
                style: TextStyle(color: Colors.grey.shade700),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {},
                child: const Text("Edit Profile"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
