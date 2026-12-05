# LLVM flang (repkgs): gnu.cmake's flags in flang's spelling, OpenMP from LLVM's libomp (its
# Fortran modules built by flang), and no -fallow-argument-mismatch, which flang does not need (it
# warns)
enable_language (Fortran)
set(src_root_dir ${CMAKE_SOURCE_DIR}/..)

set(CMAKE_CXX_FLAGS_RELEASE      "-O2 -fPIC -fopenmp")
set(CMAKE_C_FLAGS_RELEASE        "-O2 -fPIC -fopenmp")
set(CMAKE_Fortran_FLAGS          "-O2 -fPIC -fopenmp -ffixed-line-length=132")
set(CMAKE_CXX_FLAGS_DEBUG        "-g -O0 -fPIC")
set(CMAKE_C_FLAGS_DEBUG          "-g -O0 -fPIC")

set(cpp_compiler_flags           "-std=c++17")
set(dialect                      "")
set(bounds                       "")

set(file_preprocessor_flag       "-cpp")
set(openmp_flag                  "-fopenmp")
set(traceback_flag               "")

set(CMAKE_POSITION_INDEPENDENT_CODE ON)
