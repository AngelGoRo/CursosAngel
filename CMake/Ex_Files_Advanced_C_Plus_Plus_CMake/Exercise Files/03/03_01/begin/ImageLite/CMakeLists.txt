cmake_minimum_required(VERSION 3.15)
project(imagelite
    VERSION 1.0.0
    DESCRIPTION "A lightweight image processing library and CLI tool"
    )

set(CMAKE_RUNTIME_OUTPUT_DIRECTORY ${CMAKE_CURRENT_SOURCE_DIR}/bin)
set(SAMPLE_IMAGES_DIR ${PROJECT_SOURCE_DIR}/sample_images)

function(add_imagelite_module name use_stb)
    add_library(${name} STATIC ${ARGN})

    target_include_directories(${name}
        PUBLIC 
            ${CMAKE_CURRENT_SOURCE_DIR}/include
    )

    if (${use_stb})
        target_include_directories(${name}
            PRIVATE ${PROJECT_SOURCE_DIR}/external/stb
        )
    endif()
endfunction()



add_subdirectory(libs/core)
add_subdirectory(libs/filters)

add_executable(imagelite    apps/cli/src/main.cpp)

# Este commando determina como se crea el archivo build_info.txt
add_custom_command(
    OUTPUT ${CMAKE_BINARY_DIR}/build_info.txt
    COMMAND ${CMAKE_COMMAND} -E echo "imagelite Build Information:"
     > ${CMAKE_BINARY_DIR}/build_info.txt
    COMMAND ${CMAKE_COMMAND} -E echo "CMake Version: ${CMAKE_VERSION}"
     >> ${CMAKE_BINARY_DIR}/build_info.txt
    COMMAND ${CMAKE_COMMAND} -E echo "C++ Compiler: ${CMAKE_CXX_COMPILER_ID} ${CMAKE_CXX_COMPILER_VERSION}"
     >> ${CMAKE_BINARY_DIR}/build_info.txt
    COMMAND ${CMAKE_COMMAND} -E echo "System: ${CMAKE_SYSTEM_NAME} ${CMAKE_SYSTEM_VERSION}"
     >> ${CMAKE_BINARY_DIR}/build_info.txt
    COMMAND ${CMAKE_COMMAND} -E echo "Proyect Version: ${PROJECT_VERSION} written in ${PROJECT_LANGUAGES}"
     >> ${CMAKE_BINARY_DIR}/build_info.txt
    COMMAND ${CMAKE_COMMAND} -E echo "Proyect Description: ${PROJECT_DESCRIPTION}"
     >> ${CMAKE_BINARY_DIR}/build_info.txt
    COMMENT "Generating detailed build information file"
    VERBATIM  #Ensures all aregumments are passed exactly as written, preserving spaces and special characters
)

add_custom_target(build_info ALL # This target it will be executed every time you build the project
    DEPENDS ${CMAKE_BINARY_DIR}/build_info.txt
    COMMENT "Build information file generated at ${CMAKE_BINARY_DIR}/build_info.txt"
)

add_custom_target(run
    COMMAND imagelite blur ${SAMPLE_IMAGES_DIR}/input.jpg ${SAMPLE_IMAGES_DIR}/output-blur.jpg 5
    DEPENDS imagelite
    WORKING_DIRECTORY ${CMAKE_RUNTIME_OUTPUT_DIRECTORY}
    COMMENT "Running imagelite blur command"
)

add_custom_target(gray
    COMMAND imagelite grayscale ${SAMPLE_IMAGES_DIR}/input.jpg ${SAMPLE_IMAGES_DIR}/output-gray.jpg 
    #DEPENDS imagelite
    #WORKING_DIRECTORY ${CMAKE_RUNTIME_OUTPUT_DIRECTORY}
    #COMMENT "---- Running imagelite grayscale command ----"
)

# Pre-build command
add_custom_command(TARGET imagelite
    PRE_BUILD
    COMMAND ${CMAKE_COMMAND} -E copy "${CMAKE_SOURCE_DIR}/README.md" "${CMAKE_BINARY_DIR}/README.md"
    COMMAND ${CMAKE_COMMAND} -E echo "README.md copied to build directory."
    COMMAND ${CMAKE_COMMAND} -E make_directory "${CMAKE_SOURCE_DIR}/temp"
    COMMAND ${CMAKE_COMMAND} -E echo "Temporary directory created in ${CMAKE_SOURCE_DIR}/temp"
    COMMAND ${CMAKE_COMMAND} -E echo "--- Starting build of imagelite ---"
    COMMENT "--- Pre-build steps ---"
)

# Post-build command
add_custom_command(TARGET imagelite
    POST_BUILD
    COMMAND ${CMAKE_COMMAND} -E echo "Executable located at: ${CMAKE_RUNTIME_OUTPUT_DIRECTORY}/imagelite"
    COMMAND ${CMAKE_COMMAND} -E rm -rf "${CMAKE_SOURCE_DIR}/temp"
    COMMAND ${CMAKE_COMMAND} -E echo "Temporary directory in ${CMAKE_SOURCE_DIR}/temp deleted."
    COMMENT "--- Post-build steps ---"
)


TARGet_link_libraries(imagelite 
        PRIVATE 
            imagelite_core imagelite_filters)

target_include_directories(imagelite
    PRIVATE 
        ${CMAKE_CURRENT_SOURCE_DIR}/libs/core/include
        ${CMAKE_CURRENT_SOURCE_DIR}/libs/filters/include
        #${CMAKE_CURRENT_SOURCE_DIR}/apps/cli/include
)
