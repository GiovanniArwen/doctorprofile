import 'dart:ffi';

import 'package:doctorprofile/colors.dart';
import 'package:flutter/material.dart';

class Doctorprofile extends StatefulWidget {
  const Doctorprofile({super.key});

  @override
  State<Doctorprofile> createState() => _DoctorprofileState();
}

class _DoctorprofileState extends State<Doctorprofile> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: MyColors.bluecolor,
        centerTitle: true,
        leading: Icon(
          Icons.arrow_back,
          color: Colors.white,
        ),
        title: Text(
          'Doctor Profile',
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18.0),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 40,
              ),
              ProfileDetails(),
              Text(
                'About',
                style: TextStyle(
                    color:  const Color.fromARGB(255, 61, 67, 79),
                    fontWeight: FontWeight.bold,
                    fontSize: 18),
              ),
              SizedBox(
                height: 14,
              ),
              Text(
                'Proffesor of Eye special - Farmer Head of \nDepartment of Eye special, Cairo University',
                style: TextStyle(
                    color: const Color.fromARGB(255, 89, 89, 96), fontSize: 15),
              ),
              SizedBox(
                height: 15,
              ),
              Address(),
              Divider(
                color: Colors.grey, 
                thickness: 2, 
                indent: 20, 
                endIndent: 20, 
              ),
              SizedBox(
                height: 15,
              ),
              Text(
                'Contact Info',
                style: TextStyle(
                    color:  const Color.fromARGB(255, 61, 67, 79),
                    fontWeight: FontWeight.bold,
                    fontSize: 18),
              ),
              SizedBox(height: 10,),
              Contact(),
              SizedBox(
                height: 20,
              ),
              Button1(),
              SizedBox(
                height: 10,
              ),
              Button2(),
            ],
          ),
        ),
      ),
    );
  }

  SizedBox Button1() {
    return SizedBox(
      height: 55,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: MyColors.greencolor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: () {},
        child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
          Icon(
            Icons.message_rounded,
            color: MyColors.whitecolor,
          ),
          SizedBox(
            width: 10,
          ),
          Text(
            'Chat With Dr. Giovanni',
            style: TextStyle(
                color: MyColors.whitecolor,
                fontSize: 18,
                fontWeight: FontWeight.w500),
          ),
        ]),
      ),
    );
  }

  SizedBox Button2() {
    return SizedBox(
      height: 55,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: MyColors.bluecolor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: () {},
        child: Text(
          'Book an Appointment',
          style: TextStyle(
              color: MyColors.whitecolor,
              fontSize: 18,
              fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  Container Address() {
    return Container(
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
          color: MyColors.lightbluecolor,
          borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                      color: MyColors.bluecolor, shape: BoxShape.circle),
                  child: Icon(
                    Icons.medication_outlined,
                    color: MyColors.whitecolor,
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                Text(
                  'Cleopatra Hopspital',
                  style: TextStyle(color: MyColors.blackcolor, fontSize: 15),
                ),
              ],
            ),
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                      color: MyColors.bluecolor, shape: BoxShape.circle),
                  child: Icon(
                    Icons.watch_later_outlined,
                    color: MyColors.whitecolor,
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                Text(
                  '10 - 19',
                  style: TextStyle(color: MyColors.blackcolor, fontSize: 15),
                ),
              ],
            ),
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                      color: MyColors.bluecolor, shape: BoxShape.circle),
                  child: Icon(
                    Icons.location_on,
                    color: MyColors.whitecolor,
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                Text(
                  '2 Gamaa Street, Gize',
                  style: TextStyle(color: MyColors.blackcolor, fontSize: 15),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Container Contact() {
    return Container(
      height: 180,
      width: double.infinity,
      decoration: BoxDecoration(
          color: MyColors.lightbluecolor,
          borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                      color: MyColors.bluecolor, shape: BoxShape.circle),
                  child: Icon(
                    Icons.mail,
                    color: MyColors.whitecolor,
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                Text(
                  'jovanierwen6@gmail.com',
                  style: TextStyle(color: MyColors.blackcolor, fontSize: 15),
                ),
              ],
            ),
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                      color: MyColors.bluecolor, shape: BoxShape.circle),
                  child: Icon(
                    Icons.phone,
                    color: MyColors.whitecolor,
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                Text(
                  '0123941292',
                  style: TextStyle(color: MyColors.blackcolor, fontSize: 15),
                ),
              ],
            ),
            Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                      color: MyColors.bluecolor, shape: BoxShape.circle),
                  child: Icon(
                    Icons.phone,
                    color: MyColors.whitecolor,
                  ),
                ),
                SizedBox(
                  width: 10,
                ),
                Text(
                  '0112942192',
                  style: TextStyle(color: MyColors.blackcolor, fontSize: 15),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Row ProfileDetails() {
    return Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipOval(
              child: Image.asset(
            'assets/doctorprofile.jpg',
            width: 170,
            height: 170,
            fit: BoxFit.cover,
          )),
          SizedBox(
            width: 8,
          ),
          Expanded(
            child: Container(
                height: 200,
                width: 170,
                decoration: BoxDecoration(color: Colors.white),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Dr. Giovanni Arwen',
                      style: TextStyle(
                          color: MyColors.bluecolor,
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Eye Special',
                      style: TextStyle(
                        color: MyColors.blackcolor,
                        fontSize: 17,
                      ),
                    ),
                    SizedBox(
                      height: 16,
                    ),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Icon(
                          Icons.star_rate_rounded,
                          color: MyColors.starcolor,
                          size: 27,
                        ),
                        SizedBox(
                          width: 2,
                        ),
                        Text(
                          '3',
                          style: TextStyle(
                              color: MyColors.bluecolor,
                              fontSize: 17.5,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: MyColors.lightbluecolor,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [Icon(Icons.call), Text('1')],
                            )),
                        SizedBox(
                          width: 20,
                        ),
                        Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              color: MyColors.lightbluecolor,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [Icon(Icons.call), Text('2')],
                            ))
                      ],
                    )
                  ],
                )),
          ),
        ]);
  }
}
