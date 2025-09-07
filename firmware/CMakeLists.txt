cmake_minimum_required(VERSION 3.13...3.27)

# initialize the SDK based on PICO_SDK_PATH
# note: this must happen before project()
include(pico_sdk_import.cmake)

project(template)

# initialize the Raspberry Pi Pico SDK
pico_sdk_init()

add_executable(template
    src/template.c
)

# add pico_stdlib library which aggregates commonly used features
target_link_libraries(template pico_stdlib)

# create map/bin/hex/uf2 file in addition to ELF.
pico_add_extra_outputs(template)


# enable usb output, disable uart output
pico_enable_stdio_usb(template 1)
pico_enable_stdio_uart(template 0)