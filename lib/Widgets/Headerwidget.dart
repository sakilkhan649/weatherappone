import 'package:flutter/material.dart';
import 'package:geocoding/geocoding.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../Controller/global_controller.dart';

class Headerwidget extends StatefulWidget {
  const Headerwidget({super.key});

  @override
  State<Headerwidget> createState() => _HeaderwidgetState();
}

class _HeaderwidgetState extends State<Headerwidget> {
  late String date; // late করে declare করুন
  String city = "Loading...";

  GlobalController globalController = Get.put(
    GlobalController(),
    permanent: true,
  );

  @override
  void initState() {
    super.initState();
    date = DateFormat(
      "yMMMMd",
    ).format(DateTime.now()); // initState এ assign করুন

    Future.delayed(Duration(milliseconds: 500), () {
      if (mounted) {
        getAddress(
          globalController.getLatitude().value,
          globalController.getLongitude().value,
        );
      }
    });
  }

  getAddress(lat, lon) async {
    try {
      print("Latitude: $lat, Longitude: $lon");

      if (lat == null || lon == null || lat == 0.0 || lon == 0.0) {
        setState(() {
          city = "Location not found";
        });
        return;
      }

      List<Placemark> placemark = await placemarkFromCoordinates(lat, lon);
      Placemark place = placemark[0];

      print("City found: ${place.locality}");

      setState(() {
        city = place.locality ?? place.subAdministrativeArea ?? "Unknown";
      });
    } catch (e) {
      print("Error getting address: $e");
      setState(() {
        city = "Error loading city";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(left: 20, right: 20),
          alignment: Alignment.topLeft,
          child: Text(city, style: const TextStyle(fontSize: 35, height: 2)),
        ),
        Container(
          margin: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
          alignment: Alignment.topLeft,
          child: Text(
            date,
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[700],
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }
}
