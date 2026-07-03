#include <iostream>
#include <format>
#include <vector>
#include <boost/version.hpp>

int main() {
    std::vector<int> nums = {1, 2, 3, 4, 5};

    std::cout << std::format("Hello, C++23! GCC {}.{}\n", __GNUC__, __GNUC_MINOR__);
    std::cout << std::format("Boost version: {}\n", BOOST_LIB_VERSION);
    std::cout << std::format("Vector sum: {}\n",
        [](const auto& v) { int s = 0; for (int n : v) s += n; return s; }(nums));

    return 0;
}
