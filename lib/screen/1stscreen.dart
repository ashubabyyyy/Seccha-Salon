import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class First extends StatelessWidget {
  const First({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Row(
        children: [
          Stack(
            children: [
              Align(
                alignment: AlignmentGeometry.centerRight,
                child: Image.asset("assets/images/man1.png"),
              ),
              Align(
                alignment: AlignmentGeometry.bottomCenter,
                child: Text(
                  "You Got",
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
