# qemu-arm-a9-demo

基于 QEMU Cortex-A9 的裸机最小 Demo

## 目标

- 编译一个简单 ARMv7-A（Cortex-A9）裸机程序
- 使用 semihosting 在 QEMU 终端打印信息

## 文件说明

- `Makefile`：编译规则（`arm-none-eabi-gcc` 工具链）
- `src/start.S`：启动代码，设置 SP，跳转 `main`，实现 semihosting `SYS_WRITE0`
- `src/main.c`：主程序，打印字符串并循环等待
- `linker.ld`：链接脚本，起始地址 `0x00000000`

## 依赖

- `arm-none-eabi-gcc` / `arm-none-eabi-binutils`
- `qemu-system-arm`

## 使用

1. 安装依赖：
   - Ubuntu:
     - `sudo apt update && sudo apt install -y qemu-system-arm gcc-arm-none-eabi`

2. 编译：
   - `make`

3. 运行：
   - `make run`

4. 清理：
   - `make clean`

