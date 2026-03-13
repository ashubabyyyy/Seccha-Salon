import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:seccha/homescreen/available_slots.dart';

class Prohaircutz extends StatelessWidget {
  const Prohaircutz({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 50,
              width: double.maxFinite,
              decoration: BoxDecoration(color: Color(0xffBF4011)),
            ),

            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(50),
                    bottomRight: Radius.circular(50),
                  ),
                  child: Image.asset(
                    "assets/images/prohaircutz.png",
                    width: double.maxFinite,
                    fit: BoxFit.contain,
                  ),
                ),

                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 5.0,
                    vertical: 10,
                  ),

                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Container(
                      height: 45,
                      width: 45,
                      decoration: BoxDecoration(
                        color: Color(0xffBF4011),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.arrow_back, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Row(
                children: [
                  Text(
                    "Pro hair Cutz",
                    style: GoogleFonts.poppins(
                      color: Colors.white,
                      fontSize: 29,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Spacer(),
                  Container(
                    height: 30,
                    width: 80,
                    decoration: BoxDecoration(color: Color(0xff212E3F)),
                    child: Center(
                      child: Text(
                        "N5,000",
                        style: GoogleFonts.poppins(
                          fontSize: 17,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: Row(
                children: [
                  Icon(Icons.star, color: Color(0xffBF4011)),
                  Icon(Icons.star, color: Color(0xffBF4011)),
                  Icon(Icons.star, color: Color(0xffBF4011)),
                  Icon(Icons.star, color: Color(0xffBF4011)),
                  Icon(Icons.star, color: Color(0xff808080)),
                  SizedBox(width: 15),
                  Text(
                    "Leave a Rating.",
                    style: GoogleFonts.poppins(
                      fontSize: 11,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 5),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Experience precision and style with our professional haircuts. Our skilled barbers combine classic techniques with modern trends to create a look that suits your personality and lifestyle.",
                    style: GoogleFonts.poppins(color: Colors.white),
                  ),
                  SizedBox(height: 20),
                  Text(
                    "Whether you're after a clean fade, textured crop, or traditional cut, we'll enhance your features and ensure you leave looking sharp. Enjoy a relaxing scalp massage and expert styling tips to maintain your new look between visits",
                    style: GoogleFonts.poppins(color: Colors.white),
                  ),
                ],
              ),
            ),
            SizedBox(height: 5),
           
            InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => AppointmentScreen()),
                );
              },
              child: Container(
                height: 35,
                width: 307,
                decoration: BoxDecoration(color: Color(0XFFBF4011)),
                child: Center(
                  child: Text(
                    "Book An Appointment",
                    style: GoogleFonts.poppins(
                      fontSize: 15,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
            SizedBox(height: 10),
            Text(
              "Note: You’ll be charged 10% fee if you don’t show up.",
              style: GoogleFonts.poppins(fontSize: 9, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }
}
