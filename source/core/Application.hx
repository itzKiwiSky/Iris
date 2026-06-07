package core;

import raylib.Types.ConfigFlags;
import raylib.Raylib;

typedef WindowConfig =
{
    var screenWidth:Int;
    var screenHeight:Int;
    var viewportWidth:Int;
    var viewportHeight:Int;
    var title:String;
    var resizable:Bool;
    var fullscreen:Bool;
    var fps:Int;
    var backgroundColor:String;
    var filter:String;
}

typedef ApplicationConfig =
{
    var icon:String;
    var packageID:String;
    var version:String;
    var company:String;
}

typedef Config =
{
    var window:WindowConfig;
    var modules:Array<String>;
    var application:ApplicationConfig;
}

class Application
{
    // public var scale:Float = Math.min(Raylib.GetScreenWidth() / );
    public static var fps:Int = 60;
    public static var screenWidth:Int = 0;
    public static var screenHeight:Int = 0;
    public static var viewportWidth:Int = 0;
    public static var viewportHeight:Int = 0;
    
    public static var applicationConfig:Config;
    
    static function setWindowState(states:Array<ConfigFlags>):ConfigFlags
    {
        var flags:Int = 0;
        
        for (cfg in states)
            flags |= cast cfg;
            
        return flags;
    }
    
    public static function initialize(config:Config)
    {
        var winState:Array<ConfigFlags> = new Array<ConfigFlags>();
        
        applicationConfig = config;
        
        if (config.window.fullscreen)
            winState.push(FLAG_FULLSCREEN_MODE);
            
        if (config.window.resizable)
            winState.push(FLAG_WINDOW_RESIZABLE);
            
        screenWidth = config.window.screenWidth;
        screenHeight = config.window.screenHeight;
        viewportWidth = config.window.viewportWidth;
        viewportHeight = config.window.viewportHeight;
        
        Raylib.InitWindow(1, 1, "");
        
        Raylib.SetTargetFPS(fps);
        
        Raylib.SetWindowSize(screenWidth, screenHeight);
        Raylib.SetWindowTitle(config.window.title);
        
        // call api initialization and callbacks here //
    }
    
    public static function loop()
    {
        while (!Raylib.WindowShouldClose()) {}
    }
}
