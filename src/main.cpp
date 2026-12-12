
#include "raylib.h"

int main()
{
    // Window configuration
    const int screenWidth = 800;
    const int screenHeight = 450;

    // Initialize the game window
    InitWindow(
        screenWidth,
        screenHeight,
        "My First raylib Window"
    );

    // Target 60 frames per second
    SetTargetFPS(60);

    // Main game loop
    while (!WindowShouldClose())
    {
        // Start drawing
        BeginDrawing();

        // Clear the background
        ClearBackground(RAYWHITE);

        // Draw text
        DrawText(
            "Hello, Game Developer!",
            200,
            200,
            30,
            DARKBLUE
        );

        // Finish drawing
        EndDrawing();
    }

    // Close the window
    CloseWindow();

    return 0;
}
