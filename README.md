# walls

## Install

Download to `~/Pictures/walls`:

```bash
curl -fsSL https://raw.githubusercontent.com/goon/walls/main/install.sh | bash
```

Home Manager — add the flake input:

```nix
walls.url = "github:goon/walls";
```

Import the module and enable it — `inputs` needs to be in scope:

```nix
{ ... }: {
  imports = [ inputs.walls.homeManagerModules.default ];
  walls.enable = true;
  # walls.directory = "${config.home.homeDirectory}/Pictures/walls"; # default
}
```

Originals stay untouched in the store; existing files in the target folder are kept by `install.sh`.

## Gallery

<table>
<tr>
<td><a href="wallpapers/blossom.jpg"><img src=".gallery/92f7a46886a75a4c.jpg" alt="blossom.jpg" width="480"></a></td><td><a href="wallpapers/bridge.jpg"><img src=".gallery/c58eb64a056fa11a.jpg" alt="bridge.jpg" width="480"></a></td><td><a href="wallpapers/cats.jpg"><img src=".gallery/724738565260fcf1.jpg" alt="cats.jpg" width="480"></a></td></tr>
<tr>
<td><a href="wallpapers/city.jpg"><img src=".gallery/4f18ae9f270bf140.jpg" alt="city.jpg" width="480"></a></td><td><a href="wallpapers/cloudy.jpg"><img src=".gallery/8aac6953a3b953cc.jpg" alt="cloudy.jpg" width="480"></a></td><td><a href="wallpapers/dock.jpg"><img src=".gallery/666a21f203b1b56f.jpg" alt="dock.jpg" width="480"></a></td></tr>
<tr>
<td><a href="wallpapers/fuji.jpg"><img src=".gallery/3a56949c6341bdf6.jpg" alt="fuji.jpg" width="480"></a></td><td><a href="wallpapers/galaxy.jpg"><img src=".gallery/e45dd6de7befcc21.jpg" alt="galaxy.jpg" width="480"></a></td><td><a href="wallpapers/jean.jpg"><img src=".gallery/1a80f2b6d6db34f2.jpg" alt="jean.jpg" width="480"></a></td></tr>
<tr>
<td><a href="wallpapers/land.jpg"><img src=".gallery/a54d020e19ab5b32.jpg" alt="land.jpg" width="480"></a></td><td><a href="wallpapers/moonlight.jpg"><img src=".gallery/52e9433b1b3e6fbf.jpg" alt="moonlight.jpg" width="480"></a></td><td><a href="wallpapers/onna.jpg"><img src=".gallery/dfe459d330d5536c.jpg" alt="onna.jpg" width="480"></a></td></tr>
<tr>
<td><a href="wallpapers/overlook.jpg"><img src=".gallery/e6aa33eb6b6c3b7e.jpg" alt="overlook.jpg" width="480"></a></td><td><a href="wallpapers/stairs.jpg"><img src=".gallery/a0bc83019e24b0cc.jpg" alt="stairs.jpg" width="480"></a></td><td><a href="wallpapers/street.jpg"><img src=".gallery/281c852243341a7b.jpg" alt="street.jpg" width="480"></a></td></tr>
<tr>
<td><a href="wallpapers/train.jpg"><img src=".gallery/76ad499c8621791d.jpg" alt="train.jpg" width="480"></a></td><td><a href="wallpapers/underwater.jpg"><img src=".gallery/fe6821e57852efdc.jpg" alt="underwater.jpg" width="480"></a></td><td><a href="wallpapers/wanderer.jpg"><img src=".gallery/861b017f433d841f.jpg" alt="wanderer.jpg" width="480"></a></td></tr>
<tr>
<td><a href="wallpapers/wolf.jpg"><img src=".gallery/85c6198e2a4e25b7.jpg" alt="wolf.jpg" width="480"></a></td></tr>
</table>
