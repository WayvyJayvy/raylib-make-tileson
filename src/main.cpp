
#include "raylib.h"
#include "raylib-tileson.h"


int main() {
    const int SCREEN_WIDTH = 800;
    const int SCREEN_HEIGHT = 450;
    const int MAX_FPS = 0;

    InitWindow(SCREEN_WIDTH, SCREEN_HEIGHT, "Hello raylib");
    SetTargetFPS(MAX_FPS);

    Map map = LoadTiled("resources/testmap.tmj");

    while (!WindowShouldClose()) {
        BeginDrawing();
        ClearBackground(DARKGRAY);

        DrawTiled(map, 0, 0, WHITE);

        DrawFPS(5, 5);
        EndDrawing();
    }

    UnloadMap(map);

    CloseWindow();
    return 0;
}