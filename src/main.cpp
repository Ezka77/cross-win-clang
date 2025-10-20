#include <iostream>
#include <Windows.h>

int main() {
    MessageBoxA(nullptr, "Hello Windows from Linux cross-compile!", "Clang + xwin", MB_OK);
    std::cout << "Console says hello too!\n";
    return 0;
}

