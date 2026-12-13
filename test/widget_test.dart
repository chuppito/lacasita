import 'package:flutter_test/flutter_test.dart';
import 'package:lacasita/models/pizza.dart';
import 'package:lacasita/providers/cart_provider.dart';

void main() {
  test('Le panier regroupe les pizzas identiques et recalcule le total', () {
    final cart = CartProvider();
    addTearDown(cart.dispose);
    const pizza = Pizza(
      id: 'margarita',
      name: 'Margarita',
      category: 'Classiques',
      ingredients: ['Tomate', 'Mozzarella'],
      price: 10,
      imageUrl: '',
    );

    cart.addItem(pizza);
    cart.addItem(pizza);
    cart.addItem(pizza.copyWith(selectedSupplements: ['Olives'], price: 11));

    expect(cart.items, hasLength(2));
    expect(cart.itemCount, 3);
    expect(cart.totalAmount, 31);

    final original = cart.items.entries.singleWhere(
      (entry) => entry.value.pizza.selectedSupplements.isEmpty,
    );
    cart.removeSingleItem(original.key);
    expect(cart.itemCount, 2);
    expect(cart.totalAmount, 21);
  });
}
