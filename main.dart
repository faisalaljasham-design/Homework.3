import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const String _title = 'Flutter Gallery';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: _title,
      home: Scaffold(
        appBar: AppBar(title: const Text(_title)),
        body: const MyStatefulWidget(),
      ),
    );
  }
}

class MyStatefulWidget extends StatefulWidget {
  const MyStatefulWidget({super.key});

  @override
  State<MyStatefulWidget> createState() => _MyStatefulWidgetState();
}

class _MyStatefulWidgetState extends State<MyStatefulWidget> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: GridView(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, // جعلتها عمودين لتكون الصور أوضح (يمكنك إعادتها 3)
          crossAxisSpacing: 10, // مسافة أفقية
          mainAxisSpacing: 10,  // مسافة عمودية
        ),
        primary: false,
        padding: const EdgeInsets.all(20),
        children: <Widget>[
          // الصورة الأولى
          Image.asset(
            'images/download.webp',
            fit: BoxFit.cover, // لتملأ الصورة المربع بالكامل
          ),
          // الصورة الثانية
          Image.asset(
            'images/download.webp',
            fit: BoxFit.cover,
          ),
          // تكرار الصور لملء الشبكة
          Image.asset(
            'images/download.webp',
            
            fit: BoxFit.cover,
          ),
          Image.asset(
            'images/download.webp',
            fit: BoxFit.cover,
          ),
          Image.asset(
            'images/download.webp',
            fit: BoxFit.cover,
          ),
          Image.asset(
            'images/download.webp',
            fit: BoxFit.cover,
          ),
        ],
      ),
    );
  }
}