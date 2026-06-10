cmake_minimum_required(VERSION 3.16)

project(TinyCalc VERSION 1.0.0 LANGUAGES CXX)

include(GNUInstallDirs)
include(CMakePackageConfigHelpers)

add_library(tinycalc src/tinycalc.cpp)

add_library(TinyCalc::tinycalc ALIAS tinycalc)

target_include_directories(tinycalc
    PUBLIC
        $<BUILD_INTERFACE:${CMAKE_CURRENT_SOURCE_DIR}/include>
        $<INSTALL_INTERFACE:include>
)

set_target_properties(tinycalc PROPERTIES
    EXPORT_NAME tinycalc
)

install(TARGETS tinycalc
    EXPORT TinyCalcTargets
    ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)

install(DIRECTORY include/ DESTINATION ${CMAKE_INSTALL_INCLUDEDIR})

install(EXPORT TinyCalcTargets
    NAMESPACE TinyCalc::
    DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/TinyCalc
)

configure_package_config_file(
    ${CMAKE_CURRENT_SOURCE_DIR}/cmake/TinyCalcConfig.cmake.in
    ${CMAKE_CURRENT_BINARY_DIR}/TinyCalcConfig.cmake
    INSTALL_DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/TinyCalc
)

write_basic_package_version_file(
    ${CMAKE_CURRENT_BINARY_DIR}/TinyCalcConfigVersion.cmake
    VERSION ${PROJECT_VERSION}
    COMPATIBILITY SameMajorVersion
)

install(FILES
    ${CMAKE_CURRENT_BINARY_DIR}/TinyCalcConfig.cmake
    ${CMAKE_CURRENT_BINARY_DIR}/TinyCalcConfigVersion.cmake
    DESTINATION ${CMAKE_INSTALL_LIBDIR}/cmake/TinyCalc
)