import 'package:flutter/material.dart';
import 'package:grocery_store/model/cartModel.dart';
import 'package:provider/provider.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Cart")),
      body: Consumer<Cartmodel>(
        builder: (context, value, child) {
          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: value.cartItem.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: Colors.grey[200],
                        ),
                        child: ListTile(
                          leading: Image.asset(value.cartItem[index][2]),
                          title: Text(value.cartItem[index][0]),
                          subtitle: Text("Rs " + value.cartItem[index][1]),
                          trailing: IconButton(
                            onPressed: () => Provider.of<Cartmodel>(
                              context,
                              listen: false,
                            ).removeItemFromCart(index),
                            icon: Icon(Icons.cancel),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              //------------------total and pay-----------------------------------------
              Padding(
                padding: const EdgeInsets.all(36),
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    color: Colors.green,
                  ),
                  padding: EdgeInsets.all(24),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Total Price",
                            style: TextStyle(color: Colors.white),
                          ),
                          SizedBox(height: 4,),
                          Text(
                            "Rs " + value.calculateTotal(),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      Container(
                        decoration: BoxDecoration(
                          
                          borderRadius: BorderRadius.circular(8)
                        ),
                        padding: EdgeInsets.all(12),
                        child: Row(
                          children: [
                            Text("Pay Now",style: TextStyle(color: Colors.white),
                            ),
                            Icon(Icons.arrow_forward_ios,color: Colors.white,size: 16,)
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
