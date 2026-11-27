class Utils {
  static List<int> ParseIntList(String line, {Pattern separator = " "}) {
    return line.split(separator).map((str) => int.parse(str)).toList();
  }
}

// Extensions
// You can extend specific classes
extension StringExtras on String {
  List<String> get characters {
    return this.split('');
  }

  List<String> splitNewLine() {
    return this.split('\n');
  }

  List<String> splitDoubleNewLine() {
    return this.split('\n\n');
  }

  List<String> splitWhitespace() {
    return this.split(new RegExp('\\s+'));
  }
}

// You can extend types with generics
extension GenericIterableExtras<T> on Iterable<T> {
  T? whereFirst(bool fun(T element)) {
    for (T e in this) if (fun(e)) return e;
    return null;
  }
}

// You can extend Generic types where the generic type satisfies certain constraints, e.g., T extends num
extension NumIterableExtras<T extends num> on Iterable<T> {
  T sum() {
    if (this.isEmpty) return 0 as T;
    return this.reduce((a, b) => (a + b) as T);
  }
}

// You can do maps where key or value is a specific type
extension MapExtras<K> on Map<K, int> {
  int increment(K key, [int amount = 1]) {
    return update(key, (value) => value + amount, ifAbsent: () => amount);
  }
}

// You can do maps where key and value are both generic types
extension TypedMapExtras<K, V> on Map<K, V> {
  bool where(bool test(K key, V value)) {
    for (MapEntry<K, V> entry in this.entries) {
      if (test(entry.key, entry.value)) return true;
    }
    return false;
  }

  V? whereFirst(bool test(K key, V value)) {
    for (MapEntry<K, V> entry in this.entries) {
      if (test(entry.key, entry.value)) return entry.value;
    }
    return null;
  }

  V getOrSetDefault(K key, V makeDefault()) {
    final val = this[key];
    if (val != null) return val;
    final defaultValue = makeDefault();
    this[key] = defaultValue;
    return defaultValue;
  }
}
