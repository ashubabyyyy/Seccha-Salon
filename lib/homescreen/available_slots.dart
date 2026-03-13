import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class AppointmentScreen extends StatefulWidget {
  const AppointmentScreen({super.key});

  @override
  State<AppointmentScreen> createState() => _AppointmentScreenState();
}

class _AppointmentScreenState extends State<AppointmentScreen> {
  DateTime selectedDate = DateTime.now();
  int? selectedSlot;

  List<Map<String, String>> timeSlots = [
    {"time": "08:00am - 08:30am"},
    {"time": "08:30am - 09:00am"},
    {"time": "09:00am - 09:30am"},
    {"time": "09:30am - 10:00am"},
    {"time": "10:00am - 10:30am"},
    {"time": "10:30am - 11:00am"},
    {"time": "11:00am - 11:30am"},
    {"time": "11:30am - 12:00pm"},
    {"time": "12:00pm - 12:30pm"},
    {"time": "12:30pm - 01:00pm"},
    {"time": "01:00pm - 01:30pm"},
    {"time": "01:30pm - 02:00pm"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff0F0F0F),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text("Pro Hair Cutz"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            Text(
              "Pick Appointment Date",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            SizedBox(height: 10),
            // Calendar
            Container(
              decoration: BoxDecoration(
                color: Color(0xff1F2937),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: EdgeInsets.all(10),
              child: CalendarDatePicker(
                initialDate: selectedDate,
                firstDate: DateTime(2023),
                lastDate: DateTime(2035),
                onDateChanged: (date) {
                  setState(() {
                    selectedDate = date;
                  });
                },
              ),
            ),
            SizedBox(height: 20),
            Text(
              "Available Time Slots",
              style: TextStyle(color: Colors.white, fontSize: 16),
            ),
            SizedBox(height: 10),
            // Time slots grid
            Expanded(
              child: GridView.builder(
                itemCount: timeSlots.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  mainAxisSpacing: 8,
                  crossAxisSpacing: 8,
                  childAspectRatio: 0.8,
                ),
                itemBuilder: (context, index) {
                  bool isSelected = selectedSlot == index;
                  bool isDisabled =
                      index % 4 == 0 || index % 8 == 1; // example disabled
                  return GestureDetector(
                    onTap: isDisabled
                        ? null
                        : () {
                            setState(() {
                              selectedSlot = index;
                            });
                          },
                    child: Container(
                      decoration: BoxDecoration(
                        color: isDisabled
                            ? Colors.grey
                            : isSelected
                            ? Color(0xffBF4011)
                            : Color(0xff1F2937),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      padding: EdgeInsets.all(6),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            (index + 1).toString().padLeft(2, '0'),
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 5),
                          Text(
                            timeSlots[index]["time"]!,
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 10, color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            // Confirm button
            SizedBox(height: 10),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xffBF4011),
                minimumSize: Size(double.infinity, 45),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: selectedSlot == null
                  ? null
                  : () {
                      // handle payment or booking
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          backgroundColor: Colors.grey,
                          content: Text(
                            "Appointment booked for ${DateFormat.yMMMd().format(selectedDate)}, Slot ${selectedSlot! + 1}",
                          ),
                        ),
                      );
                    },
              child: Text(
                "Confirm and Pay",
                style: GoogleFonts.poppins(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
