// otp_verification_screen.dart میں یہ مکمل کوڈ رکھیں

import 'package:flutter/material.dart';

class OTPVerificationScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Gradient Background
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFE6FFFA),
              Color(0xFFF7FFE6),
            ],
          ),
        ),
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24.0),
            child: _buildOtpCard(context),
          ),
        ),
      ),
    );
  }

  Widget _buildOtpCard(BuildContext context) {
    return Card(
      elevation: 10,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            // Title and Message
            Text(
              '🔒 OTP Verification',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 8.0),
            Text(
              'A 4-digit code has been sent to your mobile.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[700],
              ),
            ),
            const SizedBox(height: 30.0),

            // OTP Input Field
            TextField(
              // 🔑 یقینی بنائیں کہ یہاں صرف نمبر کی بورڈ کھلے
              keyboardType: TextInputType.number, 
              maxLength: 4,
              textAlign: TextAlign.center,
              // ہنٹس کو دِکھانے کے لیے زیادہ سپیسنگ
              style: TextStyle(letterSpacing: 30.0, fontSize: 24), 
              decoration: InputDecoration(
                hintText: '- - - -',
                hintStyle: TextStyle(
                    letterSpacing: 30.0, color: Colors.grey[400]),
                contentPadding: const EdgeInsets.symmetric(
                    vertical: 15.0, horizontal: 15.0),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10.0),
                ),
                counterText: "", // کاؤنٹر ٹیکسٹ ہٹانا
              ),
            ),
            const SizedBox(height: 25.0),

            // Verify OTP Button
            SizedBox(
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  // TODO: Verification logic or next screen navigation
                  print('Verify OTP Button Pressed');
                  // اگر آپ پہلی سکرین پر واپس جانا چاہتے ہیں تو: Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF00C853),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  elevation: 5,
                ),
                child: Text(
                  'Verify OTP',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
