#----------------------------------------------------------------
# Generated CMake target import file.
#----------------------------------------------------------------

# Commands may need to know the format version.
set(CMAKE_IMPORT_FILE_VERSION 1)

# Import target "TinyCalc::tinycalc" for configuration ""
set_property(TARGET TinyCalc::tinycalc APPEND PROPERTY IMPORTED_CONFIGURATIONS NOCONFIG)
set_target_properties(TinyCalc::tinycalc PROPERTIES
  IMPORTED_LINK_INTERFACE_LANGUAGES_NOCONFIG "CXX"
  IMPORTED_LOCATION_NOCONFIG "${_IMPORT_PREFIX}/lib/libtinycalc.a"
  )

list(APPEND _cmake_import_check_targets TinyCalc::tinycalc )
list(APPEND _cmake_import_check_files_for_TinyCalc::tinycalc "${_IMPORT_PREFIX}/lib/libtinycalc.a" )

# Commands beyond this point should not need to know the version.
set(CMAKE_IMPORT_FILE_VERSION)
