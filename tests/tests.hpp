#ifndef METACPP_TEST_SUPPORT_HPP
#define METACPP_TEST_SUPPORT_HPP

#include <type_traits> // std::is_same
#include <iostream> // std::cout
#include <stdexcept> // std::runtime_error

namespace TestSupport {

inline void require(bool condition, const char* msg, const char* file, int line) {
    if (!condition) {
        std::cout << "[!] " << file << ':' << line << " test requirement failed: " << msg << '\n';
        throw std::runtime_error(msg);
    }
}

} // namespace TestSupport

// Regular runtime assertion
#define REQUIRE(expr) ::TestSupport::require((expr), #expr, __FILE__, __LINE__)
// Compile time assertion
#define CHECK(...) static_assert(__VA_ARGS__, #__VA_ARGS__)
// Type equality assertion
#define TYPE(T, U) static_assert(std::is_same<T, U>::value, #T "==" #U)

#endif // METACPP_TEST_SUPPORT_HPP
