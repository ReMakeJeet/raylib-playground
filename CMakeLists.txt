 
cmake_minimum_required(VERSION 3.21)

project(raylib_playground LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

find_package(raylib CONFIG REQUIRED)

add_executable(raylib_playground
    src/main.cpp
)

target_link_libraries(raylib_playground PRIVATE raylib)
