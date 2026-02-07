#include <stdint.h>
#include <stddef.h>

static volatile uint16_t* const VGA = (volatile uint16_t*)0xB8000;

void kernel_main() {
        VGA[0] = 0x0F4F;   // O
        VGA[1] = 0x0F4B;   // K
}
