cmake_minimum_required(VERSION 3.20)

project(StockMarketOrderEngine VERSION 1.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 20)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

file(GLOB_RECURSE SMOE_BACKEND_SOURCES CONFIGURE_DEPENDS
    "${CMAKE_CURRENT_SOURCE_DIR}/backend/*.cpp")

list(FILTER SMOE_BACKEND_SOURCES EXCLUDE REGEX ".*/backend/main\\.cpp$")

add_library(smoe_core ${SMOE_BACKEND_SOURCES})
target_include_directories(smoe_core PUBLIC "${CMAKE_CURRENT_SOURCE_DIR}/backend")

if(MSVC)
    target_compile_options(smoe_core PRIVATE /W4 /permissive-)
else()
    target_compile_options(smoe_core PRIVATE -Wall -Wextra -Wpedantic)
endif()

add_executable(smoe_server backend/main.cpp)
target_link_libraries(smoe_server PRIVATE smoe_core)

add_executable(smoe_tests tests/test_matching_engine.cpp)
target_link_libraries(smoe_tests PRIVATE smoe_core)

enable_testing()
add_test(NAME smoe_core_tests COMMAND smoe_tests)
