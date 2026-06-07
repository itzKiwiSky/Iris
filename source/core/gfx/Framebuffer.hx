package core.gfx;

import raylib.Types.RenderTexture;
import raylib.Raylib;

class Framebuffer
{
    public var width:Int = 0;
    public var height:Int = 0;
    
    var texture:RenderTexture;
    
    public function new(width:Int, height:Int)
    {
        texture = Raylib.LoadRenderTexture(width, height);
    }
    
    public function render() {}
}
