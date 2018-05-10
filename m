From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] misc pkgs: Fewer cross attrs
Date: Thu, 10 May 2018 17:17:27 +0000
Message-ID: <40291.c388121415@nixpkgs.nixlore.dev>
In-Reply-To: <40291@nixpkgs.nixlore.dev>
References: <40291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40291#issuecomment-388121415
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40291&attempt_id=bcca4028-3211-4b9f-8548-99899e0da0ad)

Attempted: SDL, SDL2, freetype, libdrm

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/296v36xf4hvq9ffnalwljw7ya23m8zhp-SDL2-2.0.8-dev
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/296v36xf4hvq9ffnalwljw7ya23m8zhp-SDL2-2.0.8-dev/lib  /nix/store/296v36xf4hvq9ffnalwljw7ya23m8zhp-SDL2-2.0.8-dev/bin
patching script interpreter paths in /nix/store/296v36xf4hvq9ffnalwljw7ya23m8zhp-SDL2-2.0.8-dev
/nix/store/296v36xf4hvq9ffnalwljw7ya23m8zhp-SDL2-2.0.8-dev/bin/sdl2-config: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/296v36xf4hvq9ffnalwljw7ya23m8zhp-SDL2-2.0.8-dev...
/nix/store/g9f18skhgv6gw2nfx811wlr5smyv3rs0-SDL-1.2.15
/nix/store/4qhsr779zzvrq28wv150sxj2slxwdg99-SDL2-2.0.8
/nix/store/ia9b9879xmipfb4xssi8r75ssdwyf2a3-freetype-2.9
/nix/store/2jj6pirxhm1f2f66712zdm42lj9ciwam-libdrm-2.4.91
```
