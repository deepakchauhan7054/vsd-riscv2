#include <stdio.h>
#include <stdint.h>

#define GPIO_DATA (*(volatile uint32_t *)0x00400020)
#define GPIO_DIR  (*(volatile uint32_t *)0x00400024)
#define GPIO_READ (*(volatile uint32_t *)0x00400028)

int main(void)
{
    uint32_t test_value = 0x12345678;

    GPIO_DIR = 0xFFFFFFFF;
    GPIO_DATA = test_value;

    uint32_t output_read = GPIO_READ;

    printf("GPIO DATA WRITE = %x\n", test_value);
    printf("GPIO OUTPUT READ = %x\n", output_read);

    if (output_read == test_value)
        printf("OUTPUT TEST PASSED\n");
    else
        printf("OUTPUT TEST FAILED\n");

    GPIO_DIR = 0x00000000;

    uint32_t input_read = GPIO_READ;

    printf("GPIO INPUT READ = %x\n", input_read);

    if (input_read == 0)
        printf("INPUT TEST PASSED\n");
    else
        printf("INPUT TEST FAILED\n");

    while (1) {}
}
