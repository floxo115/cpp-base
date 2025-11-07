#include <catch2/catch_test_macros.hpp>

namespace blu{
unsigned int Factorial( unsigned int number ) {
    return number <= 1 ? number : Factorial(number-1)*number;
}
}

TEST_CASE( "Factorials are computed", "[factorial2]" ) {
    REQUIRE( blu::Factorial(1) == 1 );
    REQUIRE( blu::Factorial(2) == 2 );
    REQUIRE( blu::Factorial(3) == 6 );
    REQUIRE( blu::Factorial(10) == 3628800 );
}
