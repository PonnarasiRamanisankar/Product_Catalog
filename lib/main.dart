import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:badges/badges.dart' as badges;
import 'package:equatable/equatable.dart';

void main() => runApp(const MyApp());

// ---------------- MODEL ----------------
class Product extends Equatable {
  final int id;
  final String name;
  final String image;
  final double price;
  final String description;
  final int quantity;

  const Product({
    required this.id,
    required this.name,
    required this.image,
    required this.price,
    required this.description,
    this.quantity = 0,
  });

  Product copyWith({int? quantity}) => Product(
        id: id,
        name: name,
        image: image,
        price: price,
        description: description,
        quantity: quantity ?? this.quantity,
      );

  @override
  List<Object> get props => [id, name, image, price, description, quantity];
}

final List<Product> products = [
  Product(
    id: 1,
    name: 'Shadow',
    image: 'assets/images/Shadow.jpg',
    price: 3000.0,
    description: 'Comfortable shadow sneakers perfect for daily wear.',
  ),
  Product(
    id: 2,
    name: 'Nike',
    image: 'assets/images/Nike.jpg',
    price: 3200.0,
    description: 'Classic Nike shoes with superior cushioning.',
  ),
  Product(
    id: 3,
    name: 'Irena',
    image: 'assets/images/Irena.jpg',
    price: 3400.0,
    description: 'Elegant and stylish Irena sneakers.',
  ),
  Product(
    id: 4,
    name: 'Ryan',
    image: 'assets/images/Ryan.jpg',
    price: 3600.0,
    description: 'Durable Ryan sports shoes for outdoor activities.',
  ),
  Product(
    id: 5,
    name: 'Maksim-Larin',
    image: 'assets/images/Maksim-Larin.jpg',
    price: 3800.0,
    description: 'High-quality Maksim-Larin running shoes.',
  ),
  Product(
    id: 6,
    name: 'Jayson',
    image: 'assets/images/Jayson.jpg',
    price: 4000.0,
    description: 'Jayson sneakers with excellent grip and support.',
  ),
  Product(
    id: 7,
    name: 'istock',
    image: 'assets/images/istock.jpg',
    price: 4200.0,
    description: 'Lightweight istock shoes for everyday comfort.',
  ),
  Product(
    id: 8,
    name: 'Istock (2)',
    image: 'assets/images/Istock (2).jpg',
    price: 4400.0,
    description: 'Modern Istock (2) with trendy design.',
  ),
  Product(
    id: 9,
    name: 'Istock (3)',
    image: 'assets/images/Istock (3).jpg',
    price: 4600.0,
    description: 'Premium quality Istock (3) sneakers.',
  ),
  Product(
    id: 10,
    name: 'WQueen',
    image: 'assets/images/WQueen.jpg',
    price: 4800.0,
    description: 'Stylish WQueen shoes for a royal feel.',
  ),
  Product(
    id: 11,
    name: 'skore',
    image: 'assets/images/skore.jpg',
    price: 5000.0,
    description: 'Skore shoes with excellent cushioning technology.',
  ),
  Product(
    id: 12,
    name: 'Vkin',
    image: 'assets/images/Vkin.jpg',
    price: 5200.0,
    description: 'Vkin sneakers designed for maximum performance.',
  ),
];

// ---------------- BLOC ----------------
abstract class CartEvent extends Equatable {
  const CartEvent();
  @override
  List<Object> get props => [];
}

class AddProduct extends CartEvent {
  final Product product;
  const AddProduct(this.product);
  @override
  List<Object> get props => [product];
}

class RemoveProduct extends CartEvent {
  final Product product;
  const RemoveProduct(this.product);
  @override
  List<Object> get props => [product];
}

class ChangeGalleryView extends CartEvent {
  final bool isGridView;
  const ChangeGalleryView(this.isGridView);
  @override
  List<Object> get props => [isGridView];
}

class ClearCart extends CartEvent {}

class CartState extends Equatable {
  final List<Product> cartItems;
  final bool isGridView;
  const CartState({this.cartItems = const [], this.isGridView = true});

  double get totalPrice => cartItems.fold(
        0,
        (total, item) => total + item.price * item.quantity,
      );

  @override
  List<Object> get props => [cartItems, isGridView];
}

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(const CartState()) {
    on<AddProduct>((event, emit) {
      final items = List<Product>.from(state.cartItems);
      final index = items.indexWhere((p) => p.id == event.product.id);
      if (index == -1) {
        items.add(event.product.copyWith(quantity: 1));
      } else {
        items[index] =
            items[index].copyWith(quantity: items[index].quantity + 1);
      }
      emit(CartState(cartItems: items, isGridView: state.isGridView));
    });

    on<RemoveProduct>((event, emit) {
      final items = List<Product>.from(state.cartItems);
      final index = items.indexWhere((p) => p.id == event.product.id);
      if (index != -1) {
        final current = items[index];
        if (current.quantity > 1) {
          items[index] = current.copyWith(quantity: current.quantity - 1);
        } else {
          items.removeAt(index);
        }
        emit(CartState(cartItems: items, isGridView: state.isGridView));
      }
    });

    on<ChangeGalleryView>((event, emit) {
      emit(CartState(cartItems: state.cartItems, isGridView: event.isGridView));
    });

    on<ClearCart>((event, emit) {
      emit(CartState(cartItems: [], isGridView: state.isGridView));
    });
  }
}

// ---------------- UI ----------------
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => CartBloc(),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Shoe Catalog',
          theme: ThemeData(primarySwatch: Colors.blue),
          home: const HomePage(),
        ),
      );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _isSearching = false;
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final filtered = _query.isEmpty
        ? products
        : products
            .where((p) => p.name.toLowerCase().contains(_query.toLowerCase()))
            .toList();

    return Scaffold(
      appBar: AppBar(
        title: !_isSearching
            ? const Text('Shoe Catalog')
            : TextField(
                autofocus: true,
                decoration: const InputDecoration(
                    hintText: 'Search shoes...', border: InputBorder.none),
                style: const TextStyle(color: Colors.white),
                onChanged: (v) => setState(() => _query = v),
              ),
        actions: [
          IconButton(
            icon: Icon(_isSearching ? Icons.clear : Icons.search),
            onPressed: () => setState(() {
              if (_isSearching) _query = '';
              _isSearching = !_isSearching;
            }),
          ),
          BlocBuilder<CartBloc, CartState>(
            builder: (_, state) => badges.Badge(
              badgeContent: Text(
                '${state.cartItems.fold<int>(0, (sum, i) => sum + i.quantity)}',
                style: const TextStyle(color: Colors.white, fontSize: 12),
              ),
              position: badges.BadgePosition.topEnd(top: 0, end: 3),
              child: IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CheckoutPage()),
                ),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          BlocBuilder<CartBloc, CartState>(
            builder: (_, state) => IconButton(
              icon: Icon(state.isGridView ? Icons.list : Icons.grid_view),
              onPressed: () =>
                  context.read<CartBloc>().add(ChangeGalleryView(!state.isGridView)),
            ),
          ),
          Expanded(
            child: BlocBuilder<CartBloc, CartState>(
              builder: (_, state) => state.isGridView
                  ? GridView.builder(
                      padding: const EdgeInsets.all(8),
                      itemCount: filtered.length,
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                        childAspectRatio: 0.8,
                      ),
                      itemBuilder: (_, i) =>
                          ProductTile(product: filtered[i]),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(8),
                      itemCount: filtered.length,
                      itemBuilder: (_, i) =>
                          ProductTile(product: filtered[i]),
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class ProductTile extends StatelessWidget {
  final Product product;
  const ProductTile({super.key, required this.product});

  @override
  Widget build(BuildContext context) => GestureDetector(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
              builder: (_) => ProductDetailScreen(product: product)),
        ),
        child: Card(
          elevation: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: Image.asset(
                  product.image,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) =>
                      const Center(child: Text('No Image')),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product.name,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text('₹${product.price.toStringAsFixed(0)}'),
                    ElevatedButton(
                      onPressed: () {
                        context.read<CartBloc>().add(AddProduct(product));
                        ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('${product.name} added to cart')));
                      },
                      child: const Text('Add to Cart'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
}

class ProductDetailScreen extends StatelessWidget {
  final Product product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(product.name)),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: ListView(
            children: [
              Image.asset(
                product.image,
                height: 250,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) =>
                    const Center(child: Text('No Image')),
              ),
              const SizedBox(height: 16),
              Text(product.name,
                  style: const TextStyle(
                      fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('₹${product.price.toStringAsFixed(0)}',
                  style: const TextStyle(fontSize: 20, color: Colors.green)),
              const SizedBox(height: 16),
              Text(product.description, style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 24),
              ElevatedButton.icon(
                onPressed: () {
                  context.read<CartBloc>().add(AddProduct(product));
                  ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('${product.name} added to cart')));
                },
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('Add to Cart'),
              ),
            ],
          ),
        ),
      );
}

class CheckoutPage extends StatelessWidget {
  const CheckoutPage({super.key});

  Future<void> _proceedToPayment(BuildContext context) async {
    // Show loading dialog to simulate payment process
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const AlertDialog(
        content: SizedBox(
          height: 80,
          child: Center(child: CircularProgressIndicator()),
        ),
      ),
    );

    // Simulate a delay for payment process (e.g., 2 seconds)
    await Future.delayed(const Duration(seconds: 2));

    // Close the loading dialog
    Navigator.of(context).pop();

    // Show success dialog
    await showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Payment Successful'),
        content: const Text('Thank you for your purchase!'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('OK'),
          )
        ],
      ),
    );

    // Clear the cart after successful payment
    context.read<CartBloc>().add(ClearCart());
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(
          title: const Text('Checkout'),
          actions: [
            IconButton(
                icon: const Icon(Icons.delete_forever),
                onPressed: () {
                  context.read<CartBloc>().add(ClearCart());
                  ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Cart cleared')));
                })
          ],
        ),
        body: BlocBuilder<CartBloc, CartState>(
          builder: (_, state) {
            if (state.cartItems.isEmpty) {
              return const Center(child: Text('Your cart is empty'));
            }

            return Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: state.cartItems.length,
                    itemBuilder: (_, i) {
                      final item = state.cartItems[i];
                      return ListTile(
                        leading: Image.asset(
                          item.image,
                          width: 50,
                          height: 50,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              const Center(child: Text('No Image')),
                        ),
                        title: Text(item.name),
                        subtitle: Text(
                            '₹${item.price.toStringAsFixed(0)} x ${item.quantity}'),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.remove),
                              onPressed: () {
                                context.read<CartBloc>().add(RemoveProduct(item));
                              },
                            ),
                            Text('${item.quantity}'),
                            IconButton(
                              icon: const Icon(Icons.add),
                              onPressed: () {
                                context.read<CartBloc>().add(AddProduct(item));
                              },
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(
                        'Total: ₹${state.totalPrice.toStringAsFixed(0)}',
                        style: const TextStyle(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        onPressed: () => _proceedToPayment(context),
                        child: const Text('Proceed to Payment'),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      );
}
