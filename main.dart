import 'package:flutter/material.dart';

void main() => runApp(const BirtamodAutoApp());

const green = Color(0xFF176B4D);
const yellow = Color(0xFFFFC928);

class BirtamodAutoApp extends StatelessWidget {
  const BirtamodAutoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Birtamod Auto',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: green),
        scaffoldBackgroundColor: const Color(0xFFF5F7F5),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: green,
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
      ),
      home: const HomeShell(),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int tab = 0;
  final pages = const [CustomerPage(), DriverPage(), AdminPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[tab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: (v) => setState(() => tab = v),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.person_pin_circle_outlined), selectedIcon: Icon(Icons.person_pin_circle), label: 'ग्राहक'),
          NavigationDestination(icon: Icon(Icons.electric_rickshaw_outlined), selectedIcon: Icon(Icons.electric_rickshaw), label: 'चालक'),
          NavigationDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: 'Admin'),
        ],
      ),
    );
  }
}

class CustomerPage extends StatefulWidget {
  const CustomerPage({super.key});
  @override
  State<CustomerPage> createState() => _CustomerPageState();
}

class _CustomerPageState extends State<CustomerPage> {
  final pickup = TextEditingController(text: 'बिर्तामोड');
  final destination = TextEditingController();
  double km = 5;
  bool booked = false;

  int get fare => (km * 40).round();
  int get commission => (fare * .10).round();

  @override
  void dispose() {
    pickup.dispose();
    destination.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Birtamod Auto'),
        actions: const [Padding(padding: EdgeInsets.only(right: 16), child: Icon(Icons.account_circle, size: 28))],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(colors: [green, Color(0xFF2D8B66)]),
            ),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('तपाईंको यात्रा, हाम्रो जिम्मेवारी!', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
              SizedBox(height: 8),
              Text('बिर्तामोड र आसपास अटो बुकिङ सेवा', style: TextStyle(color: Colors.white70)),
              SizedBox(height: 12),
              Icon(Icons.electric_rickshaw, color: yellow, size: 58),
            ]),
          ),
          const SizedBox(height: 18),
          const Text('यात्राको विवरण', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
          const SizedBox(height: 10),
          TextField(controller: pickup, decoration: const InputDecoration(labelText: 'कहाँबाट?', prefixIcon: Icon(Icons.my_location), border: OutlineInputBorder())),
          const SizedBox(height: 12),
          TextField(controller: destination, decoration: const InputDecoration(labelText: 'कहाँ जाने?', prefixIcon: Icon(Icons.location_on), border: OutlineInputBorder())),
          const SizedBox(height: 18),
          Text('अनुमानित दूरी: ${km.toStringAsFixed(1)} km', style: const TextStyle(fontWeight: FontWeight.w600)),
          Slider(value: km, min: 1, max: 30, divisions: 58, activeColor: green, label: '${km.toStringAsFixed(1)} km', onChanged: (v) => setState(() { km = v; booked = false; })),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(children: [
                row('दर', 'रु. ४० / km'),
                row('अनुमानित भाडा', 'रु. $fare'),
                row('कम्पनी कमिसन (१०%)', 'रु. $commission'),
                const Divider(),
                row('चालकको हिस्सा', 'रु. ${fare - commission}', bold: true),
                const SizedBox(height: 8),
                const Align(alignment: Alignment.centerLeft, child: Text('भुक्तानी: नगद मात्र', style: TextStyle(color: green, fontWeight: FontWeight.bold))),
              ]),
            ),
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            style: FilledButton.styleFrom(backgroundColor: green, padding: const EdgeInsets.all(16)),
            onPressed: () {
              if (destination.text.trim().isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('कृपया गन्तव्य लेख्नुहोस्।')));
                return;
              }
              setState(() => booked = true);
            },
            icon: const Icon(Icons.local_taxi),
            label: const Text('अटो खोज्नुहोस्'),
          ),
          if (booked) const Card(color: Color(0xFFE4F3EA), child: Padding(padding: EdgeInsets.all(14), child: Text('डेमो बुकिङ तयार भयो। वास्तविक चालकलाई अनुरोध पठाउन Firebase/backend जडान गर्नुपर्छ।'))),
          const SizedBox(height: 8),
          const Text('नोट: दूरी अहिले डेमोका लागि प्रयोगकर्ताले छानेको हो। वास्तविक दूरी GPS/नक्साबाट निकालिनेछ।', style: TextStyle(color: Colors.black54, fontSize: 12)),
        ],
      ),
    );
  }
}

Widget row(String left, String right, {bool bold = false}) => Padding(
  padding: const EdgeInsets.symmetric(vertical: 5),
  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
    Text(left, style: TextStyle(fontWeight: bold ? FontWeight.bold : FontWeight.normal)),
    Text(right, style: TextStyle(fontWeight: FontWeight.bold, color: bold ? green : null)),
  ]),
);

class DriverPage extends StatelessWidget {
  const DriverPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('चालक प्यानल')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const Card(child: ListTile(leading: CircleAvatar(backgroundColor: green, child: Icon(Icons.electric_rickshaw, color: Colors.white)), title: Text('चालक डेमो खाता'), subtitle: Text('स्वीकृति: परीक्षण मोड'))),
        const Text('बुकिङ अनुरोध', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Card(child: Column(children: [
          const ListTile(leading: Icon(Icons.location_on, color: green), title: Text('बिर्तामोड बजार'), subtitle: Text('बाट: चारपाने • अनुमानित ५ km')),
          const ListTile(leading: Icon(Icons.payments), title: Text('भाडा: रु. २००'), subtitle: Text('कम्पनी कमिसन: रु. २० • नगद')),
          Padding(padding: const EdgeInsets.all(12), child: Row(children: [
            Expanded(child: OutlinedButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('डेमोमा अनुरोध अस्वीकार गरियो।'))), child: const Text('अस्वीकार'))),
            const SizedBox(width: 10),
            Expanded(child: FilledButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('डेमोमा बुकिङ स्वीकार गरियो।'))), child: const Text('स्वीकार'))),
          ])),
        ])),
        const Card(child: ListTile(leading: Icon(Icons.info_outline), title: Text('वास्तविक चालक दर्ता'), subtitle: Text('फोन OTP, अटो नम्बर, लाइसेन्स र कागजात प्रमाणीकरण backend जडानपछि उपलब्ध हुनेछ।'))),
      ]),
    );
  }
}

class AdminPage extends StatelessWidget {
  const AdminPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Admin Dashboard')),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        const Text('व्यवसायको सारांश (डेमो)', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        const Row(children: [
          Expanded(child: SummaryCard(title: 'दर्ता चालक', value: '१२', icon: Icons.people)),
          SizedBox(width: 10),
          Expanded(child: SummaryCard(title: 'आजका बुकिङ', value: '२८', icon: Icons.local_taxi)),
        ]),
        const SizedBox(height: 10),
        const Row(children: [
          Expanded(child: SummaryCard(title: 'कुल भाडा', value: 'रु. ५,६००', icon: Icons.payments)),
          SizedBox(width: 10),
          Expanded(child: SummaryCard(title: '१०% कमिसन', value: 'रु. ५६०', icon: Icons.account_balance_wallet)),
        ]),
        const SizedBox(height: 18),
        const Text('व्यवस्थापन', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const Card(child: ListTile(leading: Icon(Icons.verified_user), title: Text('चालक स्वीकृति'), subtitle: Text('नयाँ चालकका कागजात जाँचेर स्वीकृत गर्ने'))),
        const Card(child: ListTile(leading: Icon(Icons.tune), title: Text('भाडा र कमिसन'), subtitle: Text('रु. ४० प्रति km • १०% कमिसन'))),
        const Card(child: ListTile(leading: Icon(Icons.receipt_long), title: Text('कमिसन हिसाब'), subtitle: Text('चालकबाट दैनिक/साप्ताहिक नगद हिसाब मिलाउने'))),
        const Card(child: ListTile(leading: Icon(Icons.location_city), title: Text('सेवा क्षेत्र'), subtitle: Text('बिर्तामोड र आसपास'))),
        const Text('यी तथ्याङ्कहरू नमुना मात्र हुन्; वास्तविक कारोबारसँग जोडिएका छैनन्।', style: TextStyle(color: Colors.black54, fontSize: 12)),
      ]),
    );
  }
}

class SummaryCard extends StatelessWidget {
  final String title, value;
  final IconData icon;
  const SummaryCard({super.key, required this.title, required this.value, required this.icon});
  @override
  Widget build(BuildContext context) => Card(child: Padding(
    padding: const EdgeInsets.all(14),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, color: green),
      const SizedBox(height: 10),
      Text(value, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
      Text(title, style: const TextStyle(color: Colors.black54, fontSize: 12)),
    ]),
  ));
}
