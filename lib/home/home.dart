// ignore_for_file: must_be_immutable, unused_field, non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:space_app/home/planet_detials.dart';
import 'package:space_app/models/planet.dart';

class Home extends StatefulWidget {
  const Home({super.key});
  static const String routename = 'home';

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final PageController pagecontroller = PageController();

  int currentIndex = 0;
  List<Planet> planets = [
    Planet(
        name: "sun",
        image: "assets/images/sun.png",
        model3d: "sun.glb",
        title: "The Sun: Our Solar System's Star",
        description:
            "The Sun is the heart of our solar system, a massive ball of plasma that provides heat, light, and energy to everything within its gravitational pull. Its immense size and temperature are fueled by nuclear fusion, a process that combines hydrogen atoms into helium, releasing vast amounts of energy. The Sun's magnetic field, which is constantly changing, influences solar activity like sunspots and solar flares, affecting space weather and potentially disrupting Earth-based technologies. "),
    Planet(
        name: "Mercury",
        image: "assets/images/mercury.png",
        model3d: "mercury.glb",
        title: "Mercury: The Closest Planet",
        description:
            "The Sun is the heart of our solar system, a massive ball of plasma that provides heat, light, and energy to everything within its gravitational pull. Its immense size and temperature are fueled by nuclear fusion, a process that combines hydrogen atoms into helium, releasing vast amounts of energy. The Sun's magnetic field, which is constantly changing, influences solar activity like sunspots and solar flares, affecting space weather and potentially disrupting Earth-based technologies. "),
    Planet(
        name: "Venus",
        image: "assets/images/venus.png",
        model3d: "venus.glb",
        title: "Venus: Earth's Toxic Twin",
        description:
            "Venus is often referred to as Earth's twin due to its similar size and composition. However, its thick atmosphere, composed primarily of carbon dioxide, traps heat, making it the hottest planet in our solar system. This greenhouse effect has created a hostile environment with temperatures hot enough to melt lead. Venus is also shrouded in a thick layer of sulfuric acid clouds, which reflect sunlight and give it a yellowish appearance."),
    Planet(
        name: "Earth",
        image: "assets/images/earth.png",
        model3d: "earth.glb",
        title: "Earth: Our Blue Marble",
        description:
            "Earth is the only known planet in the universe that supports life. Its unique combination of factors, including liquid water, a breathable atmosphere, and a suitable distance from the Sun, has created the ideal conditions for the development of complex organisms. Earth's magnetic field protects it from harmful solar radiation, and its atmosphere helps to regulate temperature and weather patterns."),
    Planet(
        name: "Mars",
        image: "assets/images/mars.png",
        model3d: "mars.glb",
        title: "Mars: The Red Planet",
        description:
            "Mars, often called the Red Planet due to its reddish hue caused by iron oxide, is a cold, rocky world with a thin atmosphere. It has polar ice caps, ancient riverbeds, and evidence of past volcanic activity, suggesting that it once had a warmer, wetter climate. Mars is a prime target for exploration due to its potential for past or present life, and NASA's Perseverance rover is currently searching for signs of ancient microbial life on the planet's surface."),
    Planet(
        name: "Jupiter",
        image: "assets/images/jupiter.png",
        model3d: "jupiter.glb",
        title: "Jupiter: The Gas Giant",
        description:
            "Jupiter is the largest planet in our solar system, a gas giant composed primarily of hydrogen and helium. Its Great Red Spot, a massive storm that has been raging for centuries, is a testament to its turbulent atmosphere. Jupiter has a strong magnetic field and numerous moons, including Europa, which is believed to have a subsurface ocean that could potentially harbor life."),
    Planet(
        name: "Saturn",
        image: "assets/images/saturn.png",
        model3d: "saturn.glb",
        title: "Saturn: The Ringed Planet",
        description:
            "Saturn is best known for its spectacular rings, which are composed of countless ice particles and rocks. It is a gas giant with a composition similar to Jupiter, but its rings and moons give it a distinct appearance. Saturn's largest moon, Titan, has a thick atmosphere and is the only known celestial body outside of Earth with liquid lakes and rivers."),
    Planet(
        name: "Uranus",
        image: "assets/images/uranus.png",
        model3d: "uranus.glb",
        title: "Uranus: The Tilted Planet",
        description:
            "Uranus is an ice giant with a unique axial tilt, causing its seasons to be extreme. It is surrounded by faint rings and has numerous moons, including Miranda, known for its chaotic terrain. Uranus's atmosphere is composed primarily of hydrogen, helium, and methane, giving it a pale blue color."),
    Planet(
        name: "Neptune",
        image: "assets/images/neptune.png",
        model3d: "neptune.glb",
        title: "Neptune: The Distant World",
        description:
            "Neptune is the farthest planet from the Sun and is another ice giant. Its atmosphere is similar to Uranus, but it is a deeper blue color due to the presence of methane. Neptune has several moons, including Triton, which orbits the planet in a retrograde direction and is believed to be a captured Kuiper Belt object.")
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Stack(
            children: [
              Image.asset('assets/images/Rectangle .png'),
              Image.asset('assets/images/shado.png'),
              Positioned(
                top: 26,
                left: 127,
                child: Text(
                  'Explore',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Positioned(
                top: 165,
                left: 20,
                child: Text(
                  'Which planet\nwhould you like to explor?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          Expanded(
              child: PageView.builder(
            controller: pagecontroller,
            onPageChanged: (value) {
              setState(() {
                currentIndex = value;
              });
            },
            scrollDirection: Axis.horizontal,
            itemCount: planets.length,
            itemBuilder: (context, index) {
              return Column(
                children: [
                  Image.asset(
                    planets[index].image,
                    height: 320,
                    fit: BoxFit.contain,
                  ),
                ],
              );
            },
          )),
          Container(
            margin: EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(32)),
                  child: IconButton(
                      onPressed: () {
                        pagecontroller.previousPage(
                            duration: Duration(milliseconds: 300),
                            curve: Curves.easeInOut);
                      },
                      icon: Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                      )),
                ),
                Text(
                  planets[currentIndex].name,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(32)),
                  child: IconButton(
                      onPressed: () {
                        pagecontroller.nextPage(
                            duration: Duration(milliseconds: 300),
                            curve: Curves.easeInOut);
                      },
                      icon: Icon(
                        Icons.arrow_forward,
                        color: Colors.white,
                      )),
                ),
              ],
            ),
          )
        ],
      ),
      bottomNavigationBar: Container(
        padding: EdgeInsets.all(20),
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () {
            Navigator.of(context).push(MaterialPageRoute(
              builder: (context) => Planetdetails(
                planet: planets[currentIndex],
              ),
            ));
          },
          style: ElevatedButton.styleFrom(
            alignment: Alignment.centerLeft,
            backgroundColor: Colors.red,
            foregroundColor: Colors.white,
            padding: EdgeInsets.symmetric(vertical: 16.0, horizontal: 32.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(32.0),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Explore  ${planets[currentIndex].name}',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Icon(Icons.arrow_forward),
            ],
          ),
        ),
      ),
    );
  }
}
