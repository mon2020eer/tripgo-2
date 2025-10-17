import 'package:flutter/material.dart';

void main() {
  runApp(const TripGoApp());
}

class TripGoApp extends StatefulWidget {
  const TripGoApp({Key? key}) : super(key: key);

  @override
  State<TripGoApp> createState() => _TripGoAppState();
}

class _TripGoAppState extends State<TripGoApp> {
  Locale _locale = const Locale('ar');

  void _toggleLocale() {
    setState(() {
      _locale = _locale.languageCode == 'ar' ? const Locale('en') : const Locale('ar');
    });
  }

  @override
  Widget build(BuildContext context) {
    final isAr = _locale.languageCode == 'ar';
    return MaterialApp(
      title: 'TripGo',
      debugShowCheckedModeBanner: false,
      locale: _locale,
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: const Color(0xFF1B5E20),
        colorScheme: ColorScheme.fromSwatch().copyWith(secondary: const Color(0xFFFFEB3B)),
        appBarTheme: const AppBarTheme(backgroundColor: Colors.black, foregroundColor: Colors.white),
      ),
      home: HomeScreen(onToggleLocale: _toggleLocale, isAr: isAr),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final VoidCallback onToggleLocale;
  final bool isAr;
  const HomeScreen({Key? key, required this.onToggleLocale, required this.isAr}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final title = isAr ? 'مرحبًا بك في TripGo' : 'Welcome to TripGo';
    final subtitle = isAr ? 'سافر بذكاء واختر عروضنا' : 'Travel smart — choose our offers';
    return Directionality(
      textDirection: isAr ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('TripGo'),
          actions: [
            IconButton(
              icon: const Icon(Icons.language),
              onPressed: onToggleLocale,
              tooltip: isAr ? 'تبديل اللغة' : 'Toggle language',
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(18.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 8),
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Text(title, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 6),
                      Text(subtitle),
                      const SizedBox(height: 12),
                      // simple logo placeholder
                      Container(
                        width: 96,
                        height: 96,
                        decoration: BoxDecoration(
                          color: const Color(0xFF1B5E20),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Center(
                          child: Text('TripGo', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 18),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1B5E20),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                icon: const Icon(Icons.flight_takeoff),
                label: Text(isAr ? 'حجز الرحلات' : 'Book Flights'),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => SimplePage(title: isAr ? 'الرحلات' : 'Flights', isAr: isAr)));
                },
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                icon: const Icon(Icons.hotel),
                label: Text(isAr ? 'الفنادق' : 'Hotels'),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => SimplePage(title: isAr ? 'الفنادق' : 'Hotels', isAr: isAr)));
                },
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFEB3B),
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                icon: const Icon(Icons.local_offer),
                label: Text(isAr ? 'العروض' : 'Offers'),
                onPressed: () {
                  Navigator.push(context, MaterialPageRoute(builder: (_) => SimplePage(title: isAr ? 'العروض' : 'Offers', isAr: isAr)));
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SimplePage extends StatelessWidget {
  final String title;
  final bool isAr;
  const SimplePage({Key? key, required this.title, required this.isAr}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: isAr ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        appBar: AppBar(title: Text(title)),
        body: Center(child: Text(isAr ? 'هذه صفحة تجريبية' : 'This is a demo page')),
      ),
    );
  }
}
