extern void semihosting_write0(const char *str);

int main(void) {
    semihosting_write0("Hello, qemu a9 demo!\n");
    semihosting_write0("ARM Cortex-A9 bare-metal Running...\n");
    while (1) {
        __asm__("wfi");
    }
    return 0;
}
