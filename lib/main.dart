import 'package: flutter/material.dart';

void main() => runApp(ThalluBilluApp());

class ThalluBilluApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: TeaShopScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TeaShopScreen extends StatefulWidget {
  @override
  _TeaShopScreenState createState() => _TeaShopScreenState();
}

class _TeaShopScreenState extends State<TeaShopScreen> {
  int total = 0;

  void addItem(int price, String name) {
    setState(() => total += price);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("$name added!"), duration: Duration(milliseconds: 800)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange[800],
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: 40),
            Text("THALLU BILLU", style: TextStyle(fontSize: 36, fontWeight: FontWeight.bold, color: Colors.white)),
            Text("இன்னிக்கு டோட்டல்: ₹$total", style: TextStyle(fontSize: 32, color: Colors.white)),
            Expanded(
              child: GridView.count(
                padding: EdgeInsets.all(20),
                crossAxisCount: 2,
                childAspectRatio: 1.2,
                mainAxisSpacing: 20,
                crossAxisSpacing: 20,
                children: [
                  itemButton("☕ டீ", 12),
                  itemButton("☕ காபி", 15),
                  itemButton("🍞 பன்", 10),
                  itemButton("🧈 மஸ்கா", 18),
                  itemButton("🥤 ஜூஸ்", 30),
                  itemButton("🥟 பஜ்ஜி", 10),
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                quickCash(10), quickCash(20), quickCash(50), quickCash(100),
              ],
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () { /* WhatsApp share code later */ },
              child: Text("பில் அனுப்பு", style: TextStyle(fontSize: 28)),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget itemButton(String label, int price) => ElevatedButton(
    style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.orange[900]),
    onPressed: () => addItem(price, label),
    child: Text(label, style: TextStyle(fontSize: 28), textAlign: TextAlign.center),
  );

  Widget quickCash(int amount) => ElevatedButton(
    style: ElevatedButton.styleFrom(backgroundColor: Colors.green, shape: CircleBorder(), padding: EdgeInsets.all(24)),
    onPressed: () => setState(() => total += amount),
    child: Text("₹$amount", style: TextStyle(fontSize: 24, color: Colors.white)),
  );
}
