#include <stdio.h>
#include "pico/stdlib.h"

int main() {
    stdio_init_all();
    while (true) {
        printf("(template) Hello, world!\n");
        sleep_ms(1000);
    }
}