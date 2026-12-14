{
  description = "walls wallpaper collection";

  outputs =
    { self }:
    {
      homeManagerModules.default =
        {
          config,
          lib,
          ...
        }:
        let
          cfg = config.walls;
          rel = lib.removePrefix "${config.home.homeDirectory}/" cfg.directory;
        in
        {
          options.walls = {
            enable = lib.mkEnableOption "walls wallpaper collection";
            directory = lib.mkOption {
              type = lib.types.str;
              default = "${config.home.homeDirectory}/Pictures/walls";
              description = "Directory wallpapers are linked into (must be under \$HOME).";
            };
          };

          config = lib.mkIf cfg.enable {
            home.file.${rel}.source = ./wallpapers;
          };
        };
    };
}
