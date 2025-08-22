import 'dart:io';


void main() {
  print("===== Welcome to Chinese Restaurant =====");

  //User Login 
  print("Enter your Name: ");
  String? name = stdin.readLineSync();

  print("Enter your Email: ");
  String? email = stdin.readLineSync();

  // Email 
  if (email == null || !email.contains("@")) {
    print("Invalid Email! Exiting...");
    return;
  }

  print("Enter your Password: ");
  String? password = stdin.readLineSync();

  // Password 
  if (password == null || password.isEmpty) {
    print("Password cannot be empty! Exiting...");
    return;
  }

  print("Login Successful! Welcome, $name ");
  print("=================");

Map<int, Map<String, dynamic>> menuItems = {
    1:{
    "name": "Fried rice",
    "price": 250,
    },
    2:{
    "name": "dynamic Chicken",
    "price": 350,
    },
    3:{
    "name": "Kung pao Chicken",
    "price": 400,
    },
    4:{
    "name": "Chowmen",
    "price": 300,
    },
    5:{
    "name": "fries",
    "price": 100,
    },
    6:{
    "name": "Cold drink",
    "price": 100,
    },
};


  int finalBill = 0; // store total amount
  List<Map<String, dynamic>> invoice = []; // store order items

  // order loop
  while (true) {
    print("===== Menu =====");
    menuItems.forEach((key, value) {
      print("$key. ${value["name"]} - Rs.${value["price"]}");
    });
    print("0. Exit");
    print("=================");

    // Take order from user
    print("Enter your order number: ");
    String? input = stdin.readLineSync();
    int? order = int.tryParse(input ?? "");

    if (order == 0) {
      print("Thank you for visiting!");
      break; // Exit loop
    }

    // Check order
    if (order != null && menuItems.containsKey(order)) {
      print("You ordered: ${menuItems[order]!["name"]}");

      // Ask quantity
      print("Enter quantity: ");
      String? qtyInput = stdin.readLineSync();
      int? quantity = int.tryParse(qtyInput ?? "");

      if (quantity != null && quantity > 0) {
        int price = menuItems[order]!["price"];
        int total = price * quantity;
        finalBill += total; 

        // order details save in invoice list
        invoice.add({
          "item": menuItems[order]!["name"],
          "qty": quantity,
          "price": price,
          "total": total
        });

        print("$quantity x ${menuItems[order]!["name"]} added (Rs.$total)\n");
      } else {
        print("Invalid quantity entered!\n");
      }
    } else {
      print("Invalid choice! Please try again.\n");
    }
  }

  // Final bill
  print("\n=================");
  print("===== Invoice =====");
  print("Customer: $name");
  print("Email: $email");
  print("-----------------");
  for (var item in invoice) {
    print("amount ${item["qty"]} , ${item["item"]}  Rs.${item["price"]} , = Rs.${item["total"]}");
  }
  print("-----------------");
  print("Total Payable: Rs.$finalBill");
  print("=================");
}
