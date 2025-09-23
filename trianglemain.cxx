/*
 * Name: Itay Volk
 * Email: ivolk@scu.edu
 *
 * This is where you test your code.  As automated as possilbe (I encourage feeding data to
 * the program like "a.out << data" so that you can test many different data sets.
 */
#include <iostream>
#include "triangle.h"

using namespace std;
using namespace coen_triangle;

int main(void) {
	Triangle s;
	// test sample thoroughly here
	s.foo();
	// whatever output
	cout << "My name is XXX YYY.  This is sample." << endl;
	cout << "Value of s.x is " << s.x << endl;
	s.SumTo(20);
	return 0;
}
