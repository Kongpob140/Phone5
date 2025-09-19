import 'package:flutter/material.dart';

enum Foodpic {
  menu1(namefood: "Galaxy S25", image: "assets/images/1.png"),
  menu2(namefood: "ROG Phone 9 Pro Edition", image: "assets/images/2.png"),
  menu3(namefood: "iPhone 17 Pro", image: "assets/images/3.png"),
  menu4(namefood: "Galaxy Z Fold7", image: "assets/images/4.png"),
  menu5(namefood: "Xiaomi 15 Ultra", image: "assets/images/5.png"),
  menu6(namefood: "Galaxy S24 Ultra", image: "assets/images/6.png"),
  menu7(namefood: "iPad Pro", image: "assets/images/7.png");

  const Foodpic({required this.namefood, required this.image});
  final String namefood;
  final String image;
}

enum FoodType {
  ttype1(ty: "samsung", color: Color.fromARGB(255, 200, 104, 69)),
  ttype2(ty: "Asus", color: Colors.amberAccent),
  ttype3(ty: "iPhone", color: Colors.greenAccent),
  ttype4(ty: "Xiaomi", color: Colors.deepOrangeAccent);

  final String ty;
  final Color color;
  const FoodType({required this.ty, required this.color});
}

class FoodMenu {
  FoodMenu({
    required this.name,
    required this.component,
    required this.price,
    required this.foodpic,
    required this.foodType,
  });

  String name;
  String component;
  int price;
  Foodpic foodpic;
  FoodType foodType;
}

List<FoodMenu> emp = [
  FoodMenu(
    name: "Galaxy S25 Ultra",
    component: "512TB",
    price: 40900,
    foodpic: Foodpic.menu1,
    foodType: FoodType.ttype1,
  ),
  FoodMenu(
    name: "ROG Phone 9 Pro Edition",
    component: "256TB",
    price: 47990,
    foodpic: Foodpic.menu2,
    foodType: FoodType.ttype2,
  ),
  FoodMenu(
    name: "iPhone 17 Pro",
    component: "256TB",
    price: 43900,
    foodpic: Foodpic.menu3,
    foodType: FoodType.ttype3,
  ),
  FoodMenu(
    name: "Galaxy Z Fold7",
    component: "1TB",
    price: 82900,
    foodpic: Foodpic.menu4,
    foodType: FoodType.ttype1,
  ),
  FoodMenu(
    name: "Xiaomi 15 Ultra",
    component: "512GB",
    price: 39990,
    foodpic: Foodpic.menu4,
    foodType: FoodType.ttype1,
  ),
];
