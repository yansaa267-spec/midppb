import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: PaymentUI(),
    );
  }
}

class PaymentUI extends StatelessWidget {
  const PaymentUI({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> items = [
      {
        "icon": Icons.water_drop,
        "title": "Water",
        "color": Colors.lightBlue,
      },
      {
        "icon": Icons.lightbulb,
        "title": "Electricity",
        "color": Colors.amber,
      },
      {
        "icon": Icons.local_fire_department,
        "title": "Gas",
        "color": Colors.deepOrange,
      },
      {
        "icon": Icons.shopping_bag,
        "title": "Shopping",
        "color": Colors.pink,
      },
      {
        "icon": Icons.phone_android,
        "title": "Phone",
        "color": Colors.indigo,
      },
      {
        "icon": Icons.credit_card,
        "title": "Credit Card",
        "color": Colors.green,
      },
      {
        "icon": Icons.shield,
        "title": "Insurance",
        "color": Colors.teal,
      },
      {
        "icon": Icons.home,
        "title": "Mortgage",
        "color": Colors.deepPurple,
      },
      {
        "icon": Icons.receipt_long,
        "title": "Other Bills",
        "color": Colors.blueGrey,
      },
    ];

    return Scaffold(
      backgroundColor: Colors.grey.shade300,
      body: Center(
        child: Container(
          width: 360,
          height: 650,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            boxShadow: const [
              BoxShadow(
                blurRadius: 10,
                color: Colors.black26,
              ),
            ],
          ),
          child: Column(
            children: [
              // HEADER
              Container(
                height: 180,
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Color(0xFF2E4374),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(25),
                    topRight: Radius.circular(25),
                  ),
                ),
                child: Column(
                  children: [
                    const SizedBox(height: 10),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Icon(Icons.menu,
                            color: Colors.white),
                        Text(
                          "PAYMENT",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Icon(Icons.settings,
                            color: Colors.white),
                      ],
                    ),

                    const SizedBox(height: 20),

                    const Row(
                      children: [
                        CircleAvatar(
                          radius: 30,
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.person,
                            size: 40,
                            color: Color(0xFF2E4374),
                          ),
                        ),
                        SizedBox(width: 15),
                        Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              "BALANCE",
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                            Text(
                              "\$4,180.20",
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 28,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              Expanded(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20),
                  child: GridView.builder(
                    physics:
                        const NeverScrollableScrollPhysics(),
                    itemCount: items.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 15,
                      mainAxisSpacing: 10,
                      childAspectRatio: 1.0,
                    ),
                    itemBuilder: (context, index) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircleAvatar(
                            radius: 28,
                            backgroundColor:
                                items[index]["color"],
                            child: Icon(
                              items[index]["icon"],
                              color: Colors.white,
                              size: 28,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Text(
                            items[index]["title"],
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow:
                                TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 11,
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ),

              const Padding(
                padding: EdgeInsets.only(
                  right: 20,
                  bottom: 15,
                ),
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    "more >>",
                    style: TextStyle(
                      color: Colors.lightBlue,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}