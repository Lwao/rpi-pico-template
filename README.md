# RP2040 code template

Build image with:
```sh
$ docker build -t rpi-pico-devenv .
```

Run image with:
```sh
$ docker run -it \
    --name rpi_pico_devenv \
    --mount type=bind,source=/media/$USER,target=/media/root,bind-propagation=rshared \
    --device /dev/ttyACM0 \
    -v ./firmware:/root/project \
    rpi-pico-devenv:latest
```

Copy pico_sdk_import.cmake to project folder
```sh
$ cp $PICO_SDK_PATH/external/pico_sdk_import.cmake project/
```

Setup build directory for project:
```sh
$ cmake -S . -B build
```

Build firmware:
```sh
$ cmake --build build --target template
```

Faster build setup:
```sh
$ mkdir build && \
    cd build && \
    cmake .. && \
    make
```

Flash firmware:
```sh
$ cp build/template.uf2 /media/root/RPI-RP2/
```

Monitor serial:
```sh
$ minicom -D /dev/ttyACM0 -b 115200
```

References:
- https://www.raspberrypi.com/documentation/microcontrollers/c_sdk.html
- https://github.com/raspberrypi/pico-sdk
- https://www.cs.ucr.edu/~vahid/rios/
- https://datasheets.raspberrypi.com/rp2040/rp2040-datasheet.pdf