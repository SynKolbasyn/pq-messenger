cmake_minimum_required(VERSION 3.31.6)

project(pq-messenger)

set(CMAKE_C_STANDARD 23)
set(CMAKE_C_STANDARD_REQUIRED ON)
set(CMAKE_C_EXTENSIONS OFF)

add_subdirectory(${CMAKE_CURRENT_SOURCE_DIR}/libs/notcurses)

add_executable(${PROJECT_NAME}
    ${CMAKE_CURRENT_SOURCE_DIR}/src/main.c
)

target_link_libraries(${PROJECT_NAME} PRIVATE
    notcurses
)
