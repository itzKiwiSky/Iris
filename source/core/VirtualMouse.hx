package core;

import core.gfx.Renderer;
import raylib.Types.Vector2Impl;
import raylib.Raylib;
import raylib.Types.Vector2;

class VirtualMouse
{
    static var vx:Float = 0;
    static var vy:Float = 0;
    
    public static var x:Float = 0;
    public static var y:Float = 0;
    
    public static function getPos()
    {
        var mouse:Vector2Impl = Raylib.GetMousePosition();
        vx = (mouse.x - (Raylib.GetScreenWidth() - (Application.viewportWidth * Renderer.scale)) * 0.5) / Renderer.scale;
        vy = (mouse.y - (Raylib.GetScreenHeight() - (Application.viewportHeight * Renderer.scale)) * 0.5) / Renderer.scale;
    }
}
