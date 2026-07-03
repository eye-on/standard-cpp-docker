cmake_minimum_required(VERSION 3.22)
project(hello_cpp LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 23)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Boost REQUIRED)
find_package(fmt REQUIRED)

add_executable(hello main.cpp)
target_link_libraries(hello Boost::boost fmt::fmt)
