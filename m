From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Non broken fetchcargo
Date: Tue, 11 Sep 2018 23:18:47 +0000
Message-ID: <46362.c420458165@nixpkgs.nixlore.dev>
In-Reply-To: <46362@nixpkgs.nixlore.dev>
References: <46362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46362#issuecomment-420458165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46362&attempt_id=5c87fe37-f1a2-4c31-9487-cc73c00d4ff0)

Attempted: alacritty

Partial log (click to expand)
```
checking for references to /build in /nix/store/amignn5wl2ljwhl953wdr8ladjwdl6mw-mesa-noglu-18.1.8-drivers...
shrinking RPATHs of ELF executables and libraries in /nix/store/zdagshlqwn5idnjdmq9gfyjbyaldza8j-mesa-noglu-18.1.8-osmesa
shrinking /nix/store/zdagshlqwn5idnjdmq9gfyjbyaldza8j-mesa-noglu-18.1.8-osmesa/lib/libOSMesa.so.8.0.0
strip is /nix/store/lw308kxqcm9frx4vlfjh30da1x4gsmwx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zdagshlqwn5idnjdmq9gfyjbyaldza8j-mesa-noglu-18.1.8-osmesa/lib
patching script interpreter paths in /nix/store/zdagshlqwn5idnjdmq9gfyjbyaldza8j-mesa-noglu-18.1.8-osmesa
checking for references to /build in /nix/store/zdagshlqwn5idnjdmq9gfyjbyaldza8j-mesa-noglu-18.1.8-osmesa...
building '/nix/store/d1mr1nzmlfwzq8rpmg242hffhyx3141f-libGL-1.0.0.drv'...
cannot build derivation '/nix/store/ls0n3pgsj5pifsq9askwghyd457z52k1-alacritty-unstable-2018-08-05.drv': 3 dependencies couldn't be built
error: build of '/nix/store/ls0n3pgsj5pifsq9askwghyd457z52k1-alacritty-unstable-2018-08-05.drv' failed
```
