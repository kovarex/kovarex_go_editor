// The Windows API as the editor imports it. An import is the whole program's, and raylib's names are there too:
// USER's CloseWindow and ShowCursor are named otherwise here, the GDI is left out (its Rectangle), and so are the
// macros of USER's functions that raylib's functions have the names of (DrawText, LoadImage), and min and max.
#define NOGDI
#define NOMINMAX
#define WIN32_LEAN_AND_MEAN
#define CloseWindow CloseWindowWin32
#define ShowCursor ShowCursorWin32
#include <winsock2.h>
#include <ws2tcpip.h>
#include <windows.h>
#include <shellapi.h>
#include <shlobj.h>
#undef CloseWindow
#undef ShowCursor
#undef DrawText
#undef DrawTextEx
#undef LoadImage
