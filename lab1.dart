import 'package:helloworld/counter.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Counter Tests', () {
    test('starts at 0', () {
      final counter = Counter();
      print("Test: starts at 0");
      print("Counter initial value = ${counter.value}");
      expect(counter.value, 0);
    });

    test('increments by 1', () {
      final counter = Counter();
      print("Test: increments by 1");
      counter.increment();
      print("Counter after increment = ${counter.value}");
      expect(counter.value, 1);
    });

    test('decrements by 1', () {
      final counter = Counter();
      print("Test: decrements by 1");
      counter.decrement();
      print("Counter after decrement = ${counter.value}");
      expect(counter.value, -1);
    });
  });
}




class Counter {
  int value = 0;

  void increment() {
    value++;
    print("Increment called → value = $value");
  }

  void decrement() {
    value--;
    print("Decrement called → value = $value");
  }
}
