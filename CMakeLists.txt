cmake_minimum_required(VERSION 3.15)
project(vcpkg-demo CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# 启用自动链接 vcpkg 库
set(CMAKE_FIND_PACKAGE_PREFER_CONFIG ON)

# 查找 fmt 库（常用示例）
find_package(fmt CONFIG REQUIRED)

# 如果你想使用 example-package，取消下面的注释
# find_package(example-package CONFIG REQUIRED)

# 创建可执行文件
add_executable(demo demo.cpp)

# 链接 fmt 库
target_link_libraries(demo PRIVATE fmt::fmt)

# 如果使用 example-package，添加下面的链接
# target_link_libraries(demo PRIVATE example-package::example-package)