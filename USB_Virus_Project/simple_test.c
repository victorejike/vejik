// SIMPLE TEST - This WILL work on Windows
#include <windows.h>

int WINAPI WinMain(HINSTANCE hInst, HINSTANCE hPrev, LPSTR cmd, int show) {
    // This will show a message box - so you know it's working
    MessageBox(NULL, 
        "USB VIRUS LOADED SUCCESSFULLY!\n\nThis is a test - your USB is working.",
        "TEST SUCCESSFUL", 
        MB_OK | MB_ICONINFORMATION);
    
    // Create a test file to prove it ran
    FILE *f = fopen("C:\\test_virus_ran.txt", "w");
    if (f) {
        fprintf(f, "Virus executed at %lu\n", GetTickCount());
        fclose(f);
    }
    
    return 0;
}