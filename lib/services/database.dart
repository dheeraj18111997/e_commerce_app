import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseMethods {
  Future addUserDetails(Map<String, dynamic> userInfoMap, String id) async {
    return await FirebaseFirestore.instance
        .collection("users")
        .doc(id)
        .set(userInfoMap);
  }

  Future addAllProducts(Map<String, dynamic> userInfoMap) async {
    return await FirebaseFirestore.instance
        .collection("Products")
        .add(userInfoMap);
  }

  Future addProduct(
    Map<String, dynamic> userInfoMap,
    String categoryname,
  ) async {
    return await FirebaseFirestore.instance
        .collection(categoryname)
        .add(userInfoMap);
  }

  updateStatus(String id) async {
    return await FirebaseFirestore.instance.collection("Orders").doc(id).update(
      {"Status": "Delivered"},
    );
  }

  Future<Stream<QuerySnapshot>> getProducts(String category) async {
    return await FirebaseFirestore.instance.collection(category).snapshots();
  }

  Future<Stream<QuerySnapshot>> allOrders() async {
    return await FirebaseFirestore.instance
        .collection("Orders")
        .where("Status", isEqualTo: "On the way")
        .snapshots();
  }

  Future<Stream<QuerySnapshot>> getOrders(String email) async {
    return await FirebaseFirestore.instance
        .collection("Orders")
        .where("Email", isEqualTo: email)
        .snapshots();
  }

  Future orderDetails(Map<String, dynamic> userInfoMap) async {
    return await FirebaseFirestore.instance
        .collection("Orders")
        .add(userInfoMap);
  }

  // Future<Map<String, String?>> getUserDetails(String email) async {
  //   try {
  //     DocumentSnapshot userDoc =
  //         await FirebaseFirestore.instance.collection('users').doc(email).get();

  //     if (userDoc.exists) {
  //       Map<String, dynamic> data = userDoc.data() as Map<String, dynamic>;
  //       return {
  //         'name': data['Name'] as String?,
  //         'image': data['Image'] as String?,
  //       };
  //     } else {
  //       print('No user document found for email: $email');
  //       return {'name': null, 'image': null};
  //     }
  //   } catch (e) {
  //     print('Error fetching user details: $e');
  //     return {'name': null, 'image': null};
  //   }
  // }

  Future<Map<String, String?>> getUserDetails(String email) async {
    try {
      QuerySnapshot userQuery =
          await FirebaseFirestore.instance
              .collection('users')
              .where('Email', isEqualTo: email) // Query by field 'Email'
              .limit(1) // Assume one user per email
              .get();

      print(
        'Query results count: ${userQuery.docs.length}',
      ); // Debug: How many matches?

      if (userQuery.docs.isNotEmpty) {
        DocumentSnapshot userDoc = userQuery.docs.first;
        Map<String, dynamic> data = userDoc.data() as Map<String, dynamic>;
        return {
          'name':
              data['Name']
                  as String?, // Assuming 'Name' field (adjust if lowercase)
          'image': data['Image'] as String?, // Assuming 'Image' field
        };
      } else {
        print('No user document found for email: $email');
        return {'name': null, 'image': null};
      }
    } catch (e) {
      print('Error fetching user details: $e');
      return {'name': null, 'image': null};
    }
  }

  Future<QuerySnapshot> search(String updatedname) async {
    return await FirebaseFirestore.instance
        .collection("Products")
        .where(
          "SearchKey",
          isEqualTo: updatedname.substring(0, 1).toUpperCase(),
        )
        .get();
  }
}
