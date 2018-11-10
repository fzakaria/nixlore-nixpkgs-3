From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtiff: 4.0.9 -> 2018-11-04
Date: Sat, 10 Nov 2018 11:15:56 +0000
Message-ID: <49860.c437576643@nixpkgs.nixlore.dev>
In-Reply-To: <49860@nixpkgs.nixlore.dev>
References: <49860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49860#issuecomment-437576643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49860&attempt_id=a05b2397-369b-42ae-a917-b5ca317f9aae)

Attempted: graphicsmagick

Partial log (click to expand)
```
shrinking /nix/store/r34ms9zr5v6l93n04h4sb82h5pm01hyc-graphicsmagick-1.3.30/lib/libGraphicsMagick.so.3.18.1
gzipping man pages under /nix/store/r34ms9zr5v6l93n04h4sb82h5pm01hyc-graphicsmagick-1.3.30/share/man/
strip is /nix/store/426i2d272x6c8j4shwl1377xj2cf1ijj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r34ms9zr5v6l93n04h4sb82h5pm01hyc-graphicsmagick-1.3.30/lib  /nix/store/r34ms9zr5v6l93n04h4sb82h5pm01hyc-graphicsmagick-1.3.30/bin
patching script interpreter paths in /nix/store/r34ms9zr5v6l93n04h4sb82h5pm01hyc-graphicsmagick-1.3.30
/nix/store/r34ms9zr5v6l93n04h4sb82h5pm01hyc-graphicsmagick-1.3.30/bin/GraphicsMagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/dsvsl7r2vqvjilphj8ci8skxkib89xsa-bash-4.4-p23/bin/sh"
/nix/store/r34ms9zr5v6l93n04h4sb82h5pm01hyc-graphicsmagick-1.3.30/bin/GraphicsMagick-config: interpreter directive changed from "/bin/sh" to "/nix/store/dsvsl7r2vqvjilphj8ci8skxkib89xsa-bash-4.4-p23/bin/sh"
/nix/store/r34ms9zr5v6l93n04h4sb82h5pm01hyc-graphicsmagick-1.3.30/bin/GraphicsMagick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/dsvsl7r2vqvjilphj8ci8skxkib89xsa-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/r34ms9zr5v6l93n04h4sb82h5pm01hyc-graphicsmagick-1.3.30...
/nix/store/r34ms9zr5v6l93n04h4sb82h5pm01hyc-graphicsmagick-1.3.30
```
