abstract class Coffee {
  String get description;
  double get cost;
}

class SimpleCoffee implements Coffee {
  @override
  String get description => 'Oddiy qahva';

  @override
  double get cost => 2.0;
}

abstract class CoffeeDecorator implements Coffee {
  final Coffee _coffee;

  CoffeeDecorator(this._coffee);

  @override
  String get description => _coffee.description;

  @override
  double get cost => _coffee.cost;
}

class MilkDecorator extends CoffeeDecorator {
  MilkDecorator(super.coffee);

  @override
  String get description => '${super.description} + sut';

  @override
  double get cost => super.cost + 0.5;
}

class SugarDecorator extends CoffeeDecorator {
  SugarDecorator(super.coffee);

  @override
  String get description => '${super.description} + shakar';

  @override
  double get cost => super.cost + 0.2;
}

class CaramelDecorator extends CoffeeDecorator {
  CaramelDecorator(super.coffee);

  @override
  String get description => '${super.description} + karamel';

  @override
  double get cost => super.cost + 0.7;
}
void main() {
  Coffee coffee = SimpleCoffee();
  print('${coffee.description}: \$${coffee.cost}');

  coffee = MilkDecorator(coffee);
  print('${coffee.description}: \$${coffee.cost}');

  coffee = SugarDecorator(coffee);
  print('${coffee.description}: \$${coffee.cost}');

  final special = CaramelDecorator(MilkDecorator(SimpleCoffee()));
  print('${special.description}: \$${special.cost}');
}
