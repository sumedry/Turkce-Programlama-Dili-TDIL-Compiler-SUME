cmake_minimum_required(VERSION 3.20)
project(SUME LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

# Tüm exe'ler build/bin içine düşsün (sende bazen build/bin bazen build oluyor)
set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_BINARY_DIR}/bin)

# wxWidgets (MSYS2 mingw64)
find_package(wxWidgets REQUIRED COMPONENTS core base aui stc)
include(${wxWidgets_USE_FILE})

# IDE (GUI)
add_executable(SUME WIN32
  src/main.cpp
  src/MainFrame.cpp
  src/sume.rc
)

target_include_directories(SUME PRIVATE src)
target_link_libraries(SUME PRIVATE ${wxWidgets_LIBRARIES})

# tdil compiler (console)
add_executable(tdilc
  src/tdilc.cpp
)

# tdilc kesinlikle console subsystem olsun, Unicode entrypoint istemesin
if(MINGW)
  target_link_options(tdilc PRIVATE -Wl,-subsystem,console)
endif()
