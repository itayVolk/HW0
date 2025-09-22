/*
 * Name: Itay Volk
 * Email: ivolk@scu.edu
 */
#include "triangle.h"
#include <iostream>

/*
 * Class invariants here
 * Member functions assume invariants are true
 */
namespace coen_triangle {
	Triangle::Triangle():x(100) {}

	// precondition here
	void Triangle::foo(void) {
		x = 10;
	}

	void Triangle::SumTo(int n) {
		int sum = 0;
		for (int i = 0; i <= n; i++) {
			sum += i;
			std::cout << sum << std::endl;
		}
	}
}
