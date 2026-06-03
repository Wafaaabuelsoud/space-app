// ignore_for_file: avoid_unnecessary_containers, unnecessary_string_interpolations, sized_box_for_whitespace

import 'package:flutter/material.dart';

import 'package:space_app/models/planet.dart';

class Planetdetails extends StatefulWidget {
  final Planet planet;
  const Planetdetails({
    super.key,
    required this.planet,
  });
  static const String routeName = 'planetdetails';

  @override
  State<Planetdetails> createState() => _PlanetdetailsState();
}

class _PlanetdetailsState extends State<Planetdetails> {
  final PageController pagecontroller = PageController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              height: 250,
              child: Stack(
                children: [
                  Image.asset('assets/images/Rectangle .png'),
                  Image.asset('assets/images/shado.png'),
                  Positioned(
                    top: 5,
                    left: 4,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                          color: Colors.red,
                          borderRadius: BorderRadius.circular(32)),
                      child: IconButton(
                          onPressed: () {
                            setState(() {
                              Navigator.pop(context);
                            });
                          },
                          icon: Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                          )),
                    ),
                  ),
                  Positioned(
                    top: 26,
                    left: 127,
                    child: Text(
                      '${widget.planet.name}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 160,
                    left: 20,
                    child: Text(
                      '${widget.planet.title}',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 25,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              child: Image.asset(
                widget.planet.image,
                height: 350,
                width: 350,
                fit: BoxFit.contain,
              ),
            ),
            Container(
              alignment: Alignment.topLeft,
              margin: EdgeInsets.only(left: 16, top: 16),
              child: Positioned(
                height: 40,
                child: Text(
                  'About ',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            SizedBox(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  '${widget.planet.description}',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  ),
                  textAlign: TextAlign.justify,
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
