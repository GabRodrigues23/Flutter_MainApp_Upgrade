class CounterModel {
  final int count;

  CounterModel(this.count);

  CounterModel increment() {
    return CounterModel(count + 1);
  }

  CounterModel decrement() {
    return CounterModel(count - 1);
  }
}
