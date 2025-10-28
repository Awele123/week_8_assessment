import 'package:flutter/material.dart';

void main() {
runApp(const MyApp());
}

class MyApp extends StatelessWidget {
const MyApp({super.key});

@override
Widget build(BuildContext context) {
return MaterialApp(
debugShowCheckedModeBanner: false,
home: const WelcomeScreen(),
);
}
}

class WelcomeScreen extends StatelessWidget {
const WelcomeScreen({super.key});

@override
Widget build(BuildContext context) {
return Scaffold(
backgroundColor: Colors.white,
body: Padding(
padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 60),
child: Column(
crossAxisAlignment: CrossAxisAlignment.start,
children: [
const Text(
"Welcome",
style: TextStyle(
fontSize: 32,
fontWeight: FontWeight.bold,
),
),
const SizedBox(height: 8),
const Text(
"Start by entering your phone number to continue",
style: TextStyle(
fontSize: 16,
color: Colors.black54,
),
),
const SizedBox(height: 32),

const Text(
"Phone Number",
style: TextStyle(fontSize: 15, color: Colors.black87),
),
const SizedBox(height: 8),

TextField(
keyboardType: TextInputType.phone,
decoration: InputDecoration(
hintText: "+234 800 000 0000",
hintStyle: const TextStyle(color: Colors.black45),
filled: true,
fillColor: const Color(0xFFF3F3F5),
border: OutlineInputBorder(
borderRadius: BorderRadius.circular(8),
borderSide: BorderSide.none,
),
),
),
const SizedBox(height: 24),

SizedBox(
width: double.infinity,
height: 50,
child: ElevatedButton(
style: ElevatedButton.styleFrom(
backgroundColor: const Color(0xFF5A5A5A),
shape: RoundedRectangleBorder(
borderRadius: BorderRadius.circular(8),
),
),
onPressed: () {},
child: const Row(
mainAxisAlignment: MainAxisAlignment.center,
children: [
Text(
"Continue",
style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
),
SizedBox(width: 8),
Icon(Icons.arrow_right_alt),
],
),
),
),
const SizedBox(height: 20),


const Center(
child: Text.rich(
TextSpan(
text: "By continuing, you agree to our ",
style: TextStyle(color: Colors.black54),
children: [
TextSpan(
text: "Terms & Privacy Policy",
style: TextStyle(color: Colors.blue),
),
],
),
textAlign: TextAlign.center,
),
),
],
),
),
);
}
}
