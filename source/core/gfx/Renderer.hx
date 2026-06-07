package core.gfx;

import raylib.Types.TextureFilter;
import raylib.Types.RenderTextureImpl;
import raylib.Raylib;
import raylib.Types.RenderTexture;

class Renderer
{
    public static var scale:Float = 1;
    
    public static var defaultFilter:String = "nearest";
    
    static var mainBuffer:RenderTextureImpl;
    
    public static inline function updateScale()
        scale = Math.min(Raylib.GetScreenWidth() / Application.viewportWidth, Raylib.GetScreenHeight() / Application.viewportHeight);
        
    public static function initialize()
    {
        mainBuffer = Raylib.LoadRenderTexture(Application.viewportWidth, Application.viewportHeight);
        Raylib.SetTextureFilter(mainBuffer.texture, TextureFilter.TEXTURE_FILTER_POINT);
        
        updateScale();
    }
    
    public static function render(drawFunc:() -> Void) {}
}
