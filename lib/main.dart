import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.pink)),
     
home: MyHomePage(title: "Burger Queen "),
    );
  }
}



class MyHomePage extends StatefulWidget {
  final String title;

  MyHomePage({super.key, required this.title});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme
            .of(context)
            .colorScheme
            .inversePrimary,
        title: Text(widget.title),
        centerTitle: true,
        leading: const Icon(Icons.token),
        actions: const [Icon(Icons.person)],
      ),

      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
           Container(
             color: Theme
                 .of(context)
                 .colorScheme
                 .inversePrimary,
             height: 150,
             child: Center(
               child: Card(
                 margin: const EdgeInsets.symmetric(
                   horizontal: 22,
                   vertical: 10,
                 ),
                 child: Padding(
                   padding: const EdgeInsets.all(12),
                   child: Column(
                     mainAxisSize: MainAxisSize.min,
                     mainAxisAlignment: MainAxisAlignment.start,
                     children: [
                       Row(
                         children: [
                           const Icon(Icons.location_on),
                           const Text(
                             "Mon restaurant le plus proche",
                             style: TextStyle(
                               fontSize: 10,
                               fontWeight: FontWeight.bold,
                             ),
                           ),
                           const Spacer(),
                           Text(
                             "4km",
                             style: Theme
                                 .of(context)
                                 .textTheme
                                 .bodySmall,
                           ),
                         ],
                       ),
                       Container(
                         padding: const EdgeInsets.all(8),
                         margin: const EdgeInsets.all(8),
                         decoration: BoxDecoration(
                           color: Colors.pink,
                           borderRadius: BorderRadius.circular(8),
                         ),
                         child: const Row(
                           mainAxisAlignment: MainAxisAlignment.center,
                           children: [
                             const Icon(Icons.touch_app, color: Colors.white),
                             SizedBox(width: 14),
                             Text(
                               "Commander",
                               style: TextStyle(color: Colors.white),
                             ),
                           ],
                         ),
                       ),
                     ],
                   ),
                 ),
               ),
             ),
           ),

            // en ce moment
            sectionTilte(title: "En ce moment"),
            Center(
              child: Card(
                clipBehavior: Clip.antiAlias,
                elevation: 10,
                child: Container(
                  height: MediaQuery
                      .of(context)
                      .size
                      .width * 0.99,
                  width: MediaQuery
                      .of(context)
                      .size
                      .width * 1,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/images/layer-burger.jpg"),
                      fit: BoxFit.cover,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Le burger du chef !  ", style: textStyle),
                      Text(
                        "C'est ici on va mettre en place la magie",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          backgroundColor: Theme
                              .of(
                            context,
                          )
                              .colorScheme
                              .inversePrimary,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            sectionTilte(title: "Chaud devant"),
            SizedBox(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    burgerCard(
                      name: "Twins",
                      url: "twins",
                      description: "le burger des jumaux",
                    ),
                    burgerCard(
                      name: "Big Queen",
                      url: "big-queen",
                      description:
                      "pour celle qui porte la couronne à, la maison ",
                    ),
                    burgerCard(
                      name: "Egg Bacon",
                      url: "egg-bacon-burger",
                      description: "Le burger des leves tot",
                    ),
                    burgerCard(
                      name: "prince",
                      url: "prince",
                      description: "Le préféré future roi",
                    ),
                    burgerCard(
                      name: "cheese",
                      url: "cheese",
                      description: "Le Burger de la",
                    ),
                  ],
                ),
              ),
            ),
            sectionTilte(title: "Les Accompagnements"),
            Card(
              elevation: 8,
              child: Column(
                  children: [
                    sideDish(name: "fries", url: "fries"),
                    sideDish(name: "potatoes", url: "potatoes"),
                    sideDish(name: "poutine", url: "poutine"),
                    sideDish(name: "oreo-ice", url: "oreo-ice"),
                    sideDish(name: "orange-soda", url: "orange-soda"),
                    sideDish(name: "strawberry-soda", url: "strawberry-soda"),
                    sideDish(name: "strawberry-waffle", url: "strawberry-waffle"),
                    sideDish(name: "sparkling", url: "sparkling"),
                    sideDish(name: "statistic", url: "statistic"),
                    sideDish(name: "patate-douce", url: "patate-douce"),
                    sideDish(name: "cupcake", url: "cupcake"),
                    sideDish(name: "donut", url: "donut"),
                    sideDish(name: "brownie", url: "brownie"),


                  ]),
            )

          ],
        ),
      ),
    );
  }

  TextStyle textStyle = TextStyle(
    fontWeight: FontWeight.bold,
    fontSize: 16,
    color: Colors.red,
  );

  Widget sectionTilte({required String title}) =>
      Padding(
        padding: EdgeInsets.only(left: 8, top: 8),
        child: Text(title, style: textStyle),
      );

  Container burgerCard({
    required String name,
    required String url,
    required String description,
  }) {
    double size = 300;
    TextStyle descriptionStyle = TextStyle(
      fontStyle: FontStyle.italic,
      fontWeight: FontWeight.bold,
      color: Colors.black54,
    );

    return Container(
      margin: EdgeInsets.all(12),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        color: Theme
            .of(context).secondaryHeaderColor
      ),
      height: size,
      width: size,
      child: Column(
        children: [
          Column(
            children: [
              Image.asset(
                "assets/images/$url.jpg",
                width: size,
                height: size * 0.8,
                fit: BoxFit.cover,
              ),
              Text(name, style: textStyle),
              Text(
                description,
                style: descriptionStyle,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Container sideDish({required name, required url}) {
    return Container(
      padding: EdgeInsets.all(12),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CircleAvatar(
                radius: 35,
                backgroundImage: AssetImage("assets/images/$url.jpg"),
              ),
              Text(name,
                      style:
               textStyle)
            ],
          ),
          Divider(

            indent: 8,
            thickness: 2,
            color: Colors.blueGrey,
          )
          

        ],
      )
    );
  }
}
