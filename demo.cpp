#include <iostream>
#include <fmt/format.h>

int main() {
    std::string name = "vcpkg";
    int version = 1;

    // 使用 fmt 库进行格式化输出
    std::string message = fmt::format("Hello from {} version {}!", name, version);
    std::cout << message << std::endl;

    // 更多示例
    fmt::print("This is a demo project using vcpkg\n");
    fmt::print("Numbers: {} + {} = {}\n", 10, 20, 10 + 20);
    fmt::print("Formatting: {:.2f}\n", 3.1415926);

    return 0;
}