
class CartModel{
  final int id;
  final List<productModel> product;
  final double total;
  final double discountedTotal;
  final int userId;
  final int totalProducts;
  final int totalQuantity;
  CartModel({required this.id,required this.product,required this.total,required this.discountedTotal,required this.userId,required this.totalProducts,required this.totalQuantity});

  factory CartModel.fromJson(Map<String,dynamic> json){
    return CartModel(
        id: json['id']?? 0,
        product: json['products'] == null
            ? []
            : (json['products'] as List)
            .map((e) => productModel.fromJson(e))
            .toList(),

        total: (json['total'] ?? 0.0 as num).toDouble(),
        discountedTotal:(json['discountedTotal'] ?? 0.0 as num).toDouble(),
        userId: json['userId']?? 0,
        totalProducts: json['totalProducts']?? 0,
        totalQuantity: json['totalQuantity'] ?? 0
    );

  }
  Map<String,dynamic> toJson(){
    return{
      'id':id,
      'total':total,
      'discountedTotal':discountedTotal,
      'userId':userId,
      'totalProducts':totalProducts,
      'totalQuantity':totalQuantity

    };
  }
}
class productModel{
  final int id;
  final String title;
  final double price;
  final int quantity;
  final double total;
  final double discountPercentage;
  final double discountedTotal;
  final String thumbnail;

  productModel({
    required this.id,
    required this.title,
    required this.price,
    required this.quantity,
    required this.total,
    required this.discountPercentage,
    required this.discountedTotal,
    required this.thumbnail,
  });
  factory productModel.fromJson(Map<String,dynamic> json){
    return productModel(
        id: json['id']?? 0,
        title: json['title'] ?? ' ',
        price: (json['price']?? 0.0 as num).toDouble(),
        quantity: json['quantity'] ?? 0,
        total: (json['quantity'] ?? 0.0 as num).toDouble(),
        discountPercentage: (json['discountPercentage']?? 0.0 as num).toDouble(),
        discountedTotal: (json['discountPercentage']?? 0.0 as num).toDouble(),
        thumbnail: json['thumbnail']?? ' '
    );
  }
}