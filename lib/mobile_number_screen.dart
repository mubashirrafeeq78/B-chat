import 'package:flutter/material.dart';

// 🚨 OTP اسکرین کو امپورٹ کرنا ضروری ہے 🚨

import 'otp_verification_screen.dart'; 

class MobileNumberScreen extends StatelessWidget {

  @override

  Widget build(BuildContext context) {

    // Gradient Background

    return Scaffold(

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

            child: Column(

              mainAxisAlignment: MainAxisAlignment.center,

              children: <Widget>[

                SizedBox(height: MediaQuery.of(context).size.height * 0.15), 

                _buildInputCard(context),

              ],

            ),

          ),

        ),

      ),

    );

  }

  Widget _buildInputCard(BuildContext context) {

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

            Text(

              '👋 Welcome!',

              textAlign: TextAlign.center,

              style: TextStyle(

                fontSize: 22,

                fontWeight: FontWeight.bold,

                color: Colors.black87,

              ),

            ),

            const SizedBox(height: 8.0),

            Text(

              'Enter your 11-digit mobile number to proceed.',

              textAlign: TextAlign.center,

              style: TextStyle(

                fontSize: 14,

                color: Colors.grey[700],

              ),

            ),

            const SizedBox(height: 30.0),

            

            // 🔑 کی بورڈ: صرف فون نمبر کے لیے

            TextField(

              keyboardType: TextInputType.phone, 

              maxLength: 11,

              decoration: InputDecoration(

                hintText: 'e.g., 03XXXXXXXXX',

                hintStyle: TextStyle(color: Colors.grey[400]),

                contentPadding: const EdgeInsets.symmetric(

                    vertical: 15.0, horizontal: 15.0),

                border: OutlineInputBorder(

                  borderRadius: BorderRadius.circular(10.0),

                ),

                focusedBorder: OutlineInputBorder(

                  borderRadius: BorderRadius.circular(10.0),

                  borderSide: BorderSide(color: Colors.green, width: 2.0),

                ),

                counterText: "",

              ),

            ),

            const SizedBox(height: 25.0),

            SizedBox(

              height: 50,

              child: ElevatedButton(

                onPressed: () {

                  // 🚀 OTP اسکرین پر نیویگیٹ کریں 🚀

                  Navigator.push(

                    context,

                    MaterialPageRoute(

                      builder: (context) => OTPVerificationScreen(),

                    ),

                  );

                },

                style: ElevatedButton.styleFrom(

                  backgroundColor: Color(0xFF00C853),

                  shape: RoundedRectangleBorder(

                    borderRadius: BorderRadius.circular(10.0),

                  ),

                  elevation: 5,

                ),

                child: Text(

                  'Continue',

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

