cmake_minimum_required(VERSION 3.15) 
project(Project LANGUAGES CXX)

#Use modern C++(change to 20 if you want C++ 20)
set(CMAKE_CXX_STANDARD 20) 
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

add_subdirectory(external/Catch2-3.11.0)

file(GLOB_RECURSE SOURCES CONFIGURE_DEPENDS
    "${CMAKE_CURRENT_SOURCE_DIR}/src/*.cpp"
    "${CMAKE_CURRENT_SOURCE_DIR}/src/*.c"
)

# Make a copy of SOURCES
set(SOURCES_WO_TESTS ${SOURCES})

# Exclude files that start with "test_"
list(FILTER SOURCES_WO_TESTS EXCLUDE REGEX ".*/test.*\\.(c|cpp)$")

# Make a copy of SOURCES
set(SOURCES_WO_MAIN ${SOURCES})

# Exclude files that start with "test_"
list(FILTER SOURCES_WO_MAIN EXCLUDE REGEX ".*/main.cpp$")

#-- - Add your executable -- -
add_executable(tests ${SOURCES_WO_MAIN})
add_executable(${PROJECT_NAME} ${SOURCES_WO_TESTS})
target_include_directories(${PROJECT_NAME}
    PUBLIC
        ${CMAKE_CURRENT_SOURCE_DIR}/src
)
#Lb
target_link_libraries(tests PRIVATE Catch2::Catch2WithMain)
