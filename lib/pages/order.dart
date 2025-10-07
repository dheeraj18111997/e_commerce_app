import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shoppingapp/services/database.dart';
import 'package:shoppingapp/services/shared_pref.dart';
import 'package:shoppingapp/widget/support_widget.dart';

class Order extends StatefulWidget {
  const Order({super.key});

  @override
  State<Order> createState() => _OrderState();
}

class _OrderState extends State<Order> {
  String? email;

  getthesharedpref() async {
    email = await SharedPreferenceHelper().getUserEmail();

    setState(() {});
  }

  Stream? orderStream;

  getontheload() async {
    await getthesharedpref();
    orderStream = await DatabaseMethods().getOrders(email!);
    setState(() {});
  }

  @override
  void initState() {
    super.initState();
    getontheload();
  }

  Widget allOrders() {
    return StreamBuilder(
      stream: orderStream,
      builder: (context, AsyncSnapshot snapshot) {
        return snapshot.hasData
            ? ListView.builder(
              itemCount: snapshot.data.docs.length,
              padding: EdgeInsets.zero,

              itemBuilder: (context, index) {
                DocumentSnapshot ds = snapshot.data.docs[index];
                return Container(
                  margin: EdgeInsets.only(bottom: 20),
                  child: Material(
                    elevation: 3,
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: EdgeInsets.only(
                        left: 20,
                        top: 10,
                        bottom: 10,
                        right: 5,
                      ),
                      width: MediaQuery.of(context).size.width,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            flex: 1,
                            child: Image.network(
                              ds["ProductImage"],
                              height: 120,
                              width: 120,
                              fit: BoxFit.cover,
                            ),
                          ),
                          SizedBox(width: 30),

                          Flexible(
                            flex: 2,
                            child: Column(
                              children: [
                                Text(
                                  ds["Product"],
                                  style: AppWidget.semiBoldTextFeildStyle(),
                                  overflow: TextOverflow.visible,
                                  softWrap: true,
                                ),
                                Text(
                                  "\$" + ds["Price"],
                                  style: TextStyle(
                                    color: Color(0xFFfd6f3e),
                                    fontSize: 23,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  "Status : " + ds["Status"],
                                  style: TextStyle(
                                    color: Color(0xFFfd6f3e),
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            )
            : Container();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xfff2f2f2),
      appBar: AppBar(
        backgroundColor: Color(0xfff2f2f2),
        title: Text("Current Orders", style: AppWidget.boldTextFeildStyle()),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            Expanded(child: allOrders()),
            // Material(
            //   elevation: 3,
            //   borderRadius: BorderRadius.circular(10),
            //   child: Container(
            //     padding: EdgeInsets.only(left: 20, top: 10, bottom: 10),
            //     width: MediaQuery.of(context).size.width,
            //     decoration: BoxDecoration(
            //       color: Colors.white,
            //       borderRadius: BorderRadius.circular(10),
            //     ),
            //     child: Row(
            //       children: [
            //         Image.asset(
            //           "images/watch2.png",
            //           height: 120,
            //           width: 120,
            //           fit: BoxFit.cover,
            //         ),
            //         SizedBox(width: 30),
            //         Column(
            //           children: [
            //             Text(
            //               "Apple Watch",
            //               style: AppWidget.semiBoldTextFeildStyle(),
            //             ),
            //             Text(
            //               "\$" + "300",
            //               style: TextStyle(
            //                 color: Color(0xFFfd6f3e),
            //                 fontSize: 23,
            //                 fontWeight: FontWeight.bold,
            //               ),
            //             ),
            //           ],
            //         ),
            //       ],
            //     ),
            //   ),
            // ),
          ],
        ),
      ),
    );
  }
}
