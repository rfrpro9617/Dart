// positional arguments
void add(a, b) { // a & b are positional parameters
  print(a + b); // print() is a built-in function that will be explained later
}

// named arguments
void add({num1, num2}) {
  num1 + num2;
}

void demo() {
  add(num2: 30, num1: 1);
}
