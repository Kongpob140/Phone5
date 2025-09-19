// item.dart
import 'package:flutter/material.dart';
import 'package:mobilelab_140/models/foodmenu.dart';
import 'package:mobilelab_140/screen/addfrom.dart';

class Item extends StatefulWidget {
  const Item({super.key});

  @override
  State<Item> createState() => _ItemState();
}

class _ItemState extends State<Item> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("รายการโทรศัพท์"),
        backgroundColor: Colors.orange,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: emp.length,
              itemBuilder: (context, index) {
                Color itemColor;

                if (index < 2) {
                  itemColor = Colors.yellowAccent;
                } else if (index >= emp.length - 2) {
                  itemColor = Colors.redAccent;
                } else {
                  itemColor = Colors.white;
                }

                return Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: itemColor,
                  ),
                  margin:
                      const EdgeInsets.symmetric(horizontal: 2, vertical: 3),
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            emp[index].name,
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "ประเภทรุ่น : ${emp[index].foodType.ty}",
                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: emp[index].foodType.color,
                            ),
                          ),
                          Text(
                            "ราคา : ${emp[index].price} บาท",
                            style: const TextStyle(
                              fontSize: 25,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Image.asset(
                        emp[index].foodpic.image,
                        width: 120,
                        height: 120,
                        fit: BoxFit.cover,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          SizedBox(
            width: 100,
            height: 80,
            child: IconButton(
              icon: const Icon(
                Icons.add,
                size: 40,
                color: Colors.amber,
              ),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const Addfrom()),
                ).then((result) {
                  if (result == true) {
                    setState(() {});
                  }
                });
              },
            ),
          )
        ],
      ),
    );
  }
}
