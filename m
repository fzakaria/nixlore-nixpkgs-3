From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] misc pkgs: Fewer cross attrs
Date: Thu, 10 May 2018 17:22:48 +0000
Message-ID: <40291.c388123001@nixpkgs.nixlore.dev>
In-Reply-To: <40291@nixpkgs.nixlore.dev>
References: <40291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40291#issuecomment-388123001
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40291&attempt_id=fc59317a-5bde-44d3-963a-19912651c688)

Attempted: SDL, SDL2, freetype, libdrm

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ilbm5ski1hm78j2ln3mqq17wj0ma0vrd-SDL2-2.0.8-dev
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ilbm5ski1hm78j2ln3mqq17wj0ma0vrd-SDL2-2.0.8-dev/lib  /nix/store/ilbm5ski1hm78j2ln3mqq17wj0ma0vrd-SDL2-2.0.8-dev/bin
patching script interpreter paths in /nix/store/ilbm5ski1hm78j2ln3mqq17wj0ma0vrd-SDL2-2.0.8-dev
/nix/store/ilbm5ski1hm78j2ln3mqq17wj0ma0vrd-SDL2-2.0.8-dev/bin/sdl2-config: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ilbm5ski1hm78j2ln3mqq17wj0ma0vrd-SDL2-2.0.8-dev...
/nix/store/draxv9k1jpnbd19lxbmk0nyikkzgls8i-SDL-1.2.15
/nix/store/l42z4wqf8vgyqijyl4ypiy4yb3mplp7q-SDL2-2.0.8
/nix/store/ia9b9879xmipfb4xssi8r75ssdwyf2a3-freetype-2.9
/nix/store/v9rlg5m5x5fncwpq4bh676arqdws697c-libdrm-2.4.91
```
