import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:shoppingapp/services/database.dart';
import 'package:shoppingapp/widget/support_widget.dart';

class AllOrders extends StatefulWidget {
  const AllOrders({super.key});

  @override
  State<AllOrders> createState() => _AllOrdersState();
}

class _AllOrdersState extends State<AllOrders> {
  Stream? orderStream;

  getontheload() async {
    orderStream = await DatabaseMethods().allOrders();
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        //mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            flex: 1,
                            child: Image.network(
                              ds["Image"],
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
                                  "Name : " + ds["Name"],
                                  style: AppWidget.semiBoldTextFeildStyle(),
                                  overflow: TextOverflow.visible,
                                  softWrap: true,
                                ),
                                SizedBox(height: 3),
                                Container(
                                  width: MediaQuery.of(context).size.width / 2,
                                  child: Text(
                                    "Email : " + ds["Email"],
                                    style: AppWidget.lightTextFeildStyle(),
                                    overflow: TextOverflow.visible,
                                    softWrap: true,
                                  ),
                                ),
                                SizedBox(height: 3),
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
                                SizedBox(height: 10),
                                GestureDetector(
                                  onTap: () async {
                                    await DatabaseMethods().updateStatus(ds.id);
                                    setState(() {});
                                  },
                                  child: Container(
                                    padding: EdgeInsets.symmetric(vertical: 5),
                                    width: 150,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(10),
                                      color: Color(0xFFfd6f3e),
                                    ),
                                    child: Center(
                                      child: Text(
                                        "Done",
                                        style:
                                            AppWidget.semiBoldTextFeildStyle(),
                                      ),
                                    ),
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
      appBar: AppBar(
        title: Center(
          child: Text("All Orders", style: AppWidget.boldTextFeildStyle()),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.only(left: 20, right: 20),
        child: Column(children: [Expanded(child: allOrders())]),
      ),
    );
  }
}
