package core;

import core.Application.Config;
import raylib.Types.ConfigFlags;
import raylib.Types.ImageImpl;
import sys.io.File;
import haxe.io.Path;
import haxe.Json;
import raylib.Raylib;

class ApplicationBoot
{
    public static function start()
    {
        var args:Array<String> = Sys.args();
        
        if (args.length <= 0)
            Sys.exit(0);
            
        var configFilePath:String = Path.join([args[0], "application.json"]);
        
        var configFileData:String = File.getContent(configFilePath);
        var configData:Config = Json.parse(configFileData);
        
        Application.initialize(configData);
        
        Application.loop();
    }
}
