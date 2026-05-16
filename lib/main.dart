import 'package:flutter/material.dart';

void main() {
  runApp(const NewAmmanApp());
}

class NewAmmanApp extends StatelessWidget {
  const NewAmmanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'New Amman Smart District',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Arial',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0B3D5C)),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final Color darkBlue = const Color(0xFF0B3D5C);
  final Color lightBlue = const Color(0xFFEAF6FF);

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        drawer: _buildDrawer(context),
        appBar: AppBar(
          title: const Text(
            'New Amman',
            style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
          ),
          centerTitle: true,
          backgroundColor: darkBlue,
          iconTheme: const IconThemeData(color: Colors.white),
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white70,
            tabs: [
              Tab(icon: Icon(Icons.info), text: 'Info'),
              Tab(icon: Icon(Icons.devices), text: 'Devices'),
              Tab(icon: Icon(Icons.security), text: 'Security'),
              Tab(icon: Icon(Icons.energy_savings_leaf), text: 'Energy'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            InformationTab(),
            DevicesTab(),
            SecurityTab(),
            EnergyTab(),
          ],
        ),
      ),
    );
  }

  Drawer _buildDrawer(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          DrawerHeader(
            decoration: BoxDecoration(color: darkBlue),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 32,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.location_city,
                    color: Color(0xFF0B3D5C),
                    size: 36,
                  ),
                ),
                SizedBox(height: 15),
                Text(
                  'New Amman',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Smart District Dashboard',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          _drawerItem(Icons.home, 'Home'),
          _drawerItem(Icons.coffee, 'Smart Café'),
          _drawerItem(Icons.store, 'Smart Retail'),
          _drawerItem(Icons.house, 'Smart Homes'),
          _drawerItem(Icons.security, 'Security System'),
          _drawerItem(Icons.energy_savings_leaf, 'Energy System'),
          _drawerItem(Icons.groups, 'Project Team'),
        ],
      ),
    );
  }

  ListTile _drawerItem(IconData icon, String title) {
    return ListTile(
      leading: Icon(icon, color: darkBlue),
      title: Text(title),
      onTap: () {},
    );
  }
}

class InformationTab extends StatelessWidget {
  const InformationTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _heroSection(),
        const SizedBox(height: 20),

        const Text(
          'Main Systems',
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 12),

        _infoCard(
          imagePath: 'assets/images/cafe.jpg',
          icon: Icons.coffee,
          title: 'Smart Café',
          description:
              'Customers order coffee using JARVIS. After payment is confirmed, a robotic arm prepares the drink automatically.',
        ),

        _infoCard(
          imagePath: 'assets/images/retail.jpg',
          icon: Icons.store,
          title: 'Smart Retail Store',
          description:
              'A smart mirror helps customers try clothes virtually, suggests the correct size, and supports QR payment.',
        ),

        _infoCard(
          imagePath: 'assets/images/home.jpg',
          icon: Icons.house,
          title: 'Smart Homes',
          description:
              'Residents can control lights, doors, AC, and sensors through intelligent automation.',
        ),

        _infoCard(
          imagePath: 'assets/images/city.jpg',
          icon: Icons.smart_toy,
          title: 'JARVIS AI Controller',
          description:
              'JARVIS connects the café, retail store, homes, security, and energy systems into one smart district.',
        ),
      ],
    );
  }

  Widget _heroSection() {
    return Container(
      height: 270,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: const DecorationImage(
          image: AssetImage('assets/images/city.jpg'),
          fit: BoxFit.cover,
        ),
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: LinearGradient(
            colors: [
              Colors.black.withOpacity(0.65),
              Colors.black.withOpacity(0.15),
            ],
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
          ),
        ),
        padding: const EdgeInsets.all(22),
        alignment: Alignment.bottomLeft,
        child: const Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'New Amman Smart District',
              style: TextStyle(
                color: Colors.white,
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'An AI-powered smart district controlled by JARVIS.',
              style: TextStyle(color: Colors.white70, fontSize: 15),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoCard({
    required String imagePath,
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
            child: AspectRatio(
              aspectRatio: 16 / 9,
              child: Image.asset(
                imagePath,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 46,
                  width: 46,
                  decoration: BoxDecoration(
                    color: const Color(0xFFEAF6FF),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(icon, color: const Color(0xFF0B3D5C), size: 28),
                ),

                const SizedBox(width: 14),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 6),

                      Text(
                        description,
                        style: TextStyle(color: Colors.grey[700], height: 1.4),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DevicesTab extends StatelessWidget {
  const DevicesTab({super.key});

  @override
  Widget build(BuildContext context) {
    final devices = [
      {
        'icon': Icons.smart_toy,
        'title': 'Robotic Arm',
        'desc':
            'Used in the smart café and retail store for automated service.',
        'status': 'Active',
      },
      {
        'icon': Icons.camera_alt,
        'title': 'Smart Camera',
        'desc':
            'Detects people, monitors movement, and supports smart security.',
        'status': 'Monitoring',
      },
      {
        'icon': Icons.checkroom,
        'title': 'Smart Mirror',
        'desc':
            'Allows virtual try-on and size recommendation in the retail store.',
        'status': 'Ready',
      },
      {
        'icon': Icons.qr_code,
        'title': 'QR Payment',
        'desc': 'Customers can scan and pay quickly using digital payment.',
        'status': 'Online',
      },
      {
        'icon': Icons.lightbulb,
        'title': 'Smart Lights',
        'desc':
            'Lights are controlled automatically based on user identity and activity.',
        'status': 'Optimized',
      },
      {
        'icon': Icons.sensors,
        'title': 'Sensors',
        'desc': 'Used for motion, gas, energy, and environmental monitoring.',
        'status': 'Connected',
      },
    ];

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _topImage(),
        const SizedBox(height: 20),
        const Text(
          'Connected Devices',
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        ...devices.map(
          (device) => _deviceCard(
            icon: device['icon'] as IconData,
            title: device['title'] as String,
            desc: device['desc'] as String,
            status: device['status'] as String,
          ),
        ),
      ],
    );
  }

  Widget _topImage() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Image.asset(
        'assets/images/retail.jpg',
        height: 210,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _deviceCard({
    required IconData icon,
    required String title,
    required String desc,
    required String status,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF7FBFF),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE1EEF8)),
      ),
      child: Row(
        children: [
          Container(
            height: 55,
            width: 55,
            decoration: BoxDecoration(
              color: const Color(0xFF0B3D5C),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(icon, color: Colors.white, size: 30),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  desc,
                  style: TextStyle(color: Colors.grey[700], height: 1.3),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0F7EC),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    status,
                    style: const TextStyle(
                      color: Color(0xFF0B7A3B),
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SecurityTab extends StatelessWidget {
  const SecurityTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _imageBanner(),
        const SizedBox(height: 20),
        const Text(
          'Security Layer',
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Text(
          'JARVIS monitors the district using cameras, sensors, and access control systems to detect abnormal events.',
          style: TextStyle(color: Colors.grey[700], height: 1.5),
        ),
        const SizedBox(height: 18),

        _securityCard(
          icon: Icons.videocam,
          title: 'Smart Surveillance',
          description:
              'Cameras monitor public areas and send alerts when suspicious movement is detected.',
        ),
        _securityCard(
          icon: Icons.lock,
          title: 'Access Control',
          description:
              'Only authorized users can enter private residential and restricted areas.',
        ),
        _securityCard(
          icon: Icons.warning,
          title: 'Intruder Alert',
          description:
              'If an unknown person is detected, JARVIS sends an emergency alert.',
        ),
        _securityCard(
          icon: Icons.notifications_active,
          title: 'Real-Time Notifications',
          description:
              'The system displays instant security notifications inside the dashboard.',
        ),
      ],
    );
  }

  Widget _imageBanner() {
    return Container(
      height: 220,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        image: const DecorationImage(
          image: AssetImage('assets/images/security.jpg'),
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  Widget _securityCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.07),
            blurRadius: 11,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF0B3D5C), size: 34),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: TextStyle(color: Colors.grey[700], height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class EnergyTab extends StatelessWidget {
  const EnergyTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _energyHeader(),
        const SizedBox(height: 20),

        const Text(
          'Energy Management',
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: _smallStatusCard(
                icon: Icons.bolt,
                title: 'Power',
                value: '82%',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _smallStatusCard(
                icon: Icons.solar_power,
                title: 'Solar',
                value: '45%',
              ),
            ),
          ],
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: _smallStatusCard(
                icon: Icons.home,
                title: 'Homes',
                value: '36',
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: _smallStatusCard(
                icon: Icons.savings,
                title: 'Saved',
                value: '18%',
              ),
            ),
          ],
        ),

        const SizedBox(height: 20),

        _energyCard(
          icon: Icons.monitor_heart,
          title: 'Energy Monitoring',
          description:
              'JARVIS tracks power consumption in real time across the district.',
        ),
        _energyCard(
          icon: Icons.auto_graph,
          title: 'Load Optimization',
          description:
              'The system reduces unnecessary power usage and improves efficiency.',
        ),
        _energyCard(
          icon: Icons.energy_savings_leaf,
          title: 'Future Renewable Energy',
          description:
              'Solar panels and smart grid features can be integrated in future versions.',
        ),
      ],
    );
  }

  Widget _energyHeader() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: Image.asset(
        'assets/images/energy.jpg',
        height: 220,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }

  Widget _smallStatusCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: const Color(0xFFEAF6FF),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF0B3D5C), size: 32),
          const SizedBox(height: 8),
          Text(
            value,
            style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
          ),
          Text(title, style: TextStyle(color: Colors.grey[700])),
        ],
      ),
    );
  }

  Widget _energyCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFE1EEF8)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: const Color(0xFFEAF6FF),
            child: Icon(icon, color: const Color(0xFF0B3D5C)),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: TextStyle(color: Colors.grey[700], height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
