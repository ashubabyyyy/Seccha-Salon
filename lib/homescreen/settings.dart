import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 80),
          Center(
            child: Container(
              height: 86,
              width: 86,
              decoration: BoxDecoration(
                color: Color(0xffBEBEBE),
                borderRadius: BorderRadius.circular(25),
              ),
              child: Icon(Icons.person_2_outlined),
            ),
          ),
          SizedBox(height: 5),
          Text(
            "Ashutosh Gurung",
            style: GoogleFonts.poppins(
              fontSize: 23,
              color: Color(0xffBEBEBE),
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 5),
          Text(
            "ashutoshgurung17@gmail.com",
            style: GoogleFonts.poppins(fontSize: 14, color: Colors.white),
          ),
          SizedBox(height: 30),
          ListView.builder(
            itemCount: 5,
            shrinkWrap: true,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 15),
                child: Center(
                  child: Container(
                    height: 40,
                    width: 275,
                    decoration: BoxDecoration(
                      color: Color(0xff212E3F),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Icon(setting[index]['icon'], color: Color(0xffBEBEBE)),
                        Text(
                          setting[index]['title'],
                          style: GoogleFonts.poppins(color: Color(0xffBEBEBE)),
                        ),
                        Icon(setting[index]['icon2'], color: Color(0xffBEBEBE)),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
          SizedBox(height: 20),
          Container(
            height: 27,
            width: 107,
            decoration: BoxDecoration(
              color: Color(0xffBF4011),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: Text(
                "Sign Out",
                style: GoogleFonts.poppins(
                  color: Color(0xffBEBEBE),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SizedBox(height: 50),
          Text(
            "Version 1.0.0",
            style: GoogleFonts.poppins(color: Colors.white),
          ),
        ],
      ),
    );
  }
}

List setting = [
  {
    'icon': Icons.track_changes,
    'title': "Transaction History",
    'icon2': Icons.arrow_forward_ios_outlined,
  },
  {
    'icon': Icons.person,
    'title': "Update Profile Information",
    'icon2': Icons.arrow_forward_ios_outlined,
  },
  {
    'icon': Icons.home,
    'title': "Request Home Service",
    'icon2': Icons.arrow_forward_ios_outlined,
  },
  {
    'icon': Icons.dashboard,
    'title': "Dash me Small 2k",
    'icon2': Icons.arrow_forward_ios_outlined,
  },
  {
    'icon': Icons.currency_bitcoin,
    'title': "Customer Care Service",
    'icon2': Icons.arrow_forward_ios_outlined,
  },
];
