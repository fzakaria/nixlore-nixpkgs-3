From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] [WIP/RFC] make-derivation: default name if pname and version are both set
Date: Fri, 08 Jun 2018 14:48:31 +0000
Message-ID: <41627.c395784602@nixpkgs.nixlore.dev>
In-Reply-To: <41627@nixpkgs.nixlore.dev>
References: <41627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41627#issuecomment-395784602
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41627&attempt_id=061ae115-0243-49f6-b089-bc6250e4d0a9)

Attempted: ibus

Partial log (click to expand)
```
shrinking /nix/store/zbg4wh6fw3h48my03s1vsv5fpfz2dj1p-libgit2-0.26.0/lib/libgit2.so.0.26.0
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zbg4wh6fw3h48my03s1vsv5fpfz2dj1p-libgit2-0.26.0/lib
patching script interpreter paths in /nix/store/zbg4wh6fw3h48my03s1vsv5fpfz2dj1p-libgit2-0.26.0
checking for references to /build in /nix/store/zbg4wh6fw3h48my03s1vsv5fpfz2dj1p-libgit2-0.26.0...
cannot build derivation '/nix/store/6qxx6yqysikx04yrb2183k2z466pxqdb-cargo-0.26.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gq9pfw9gllzd8xvwi5kvm89gjz16a4xz-librsvg-2.42.4.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/k127j3g713zjn8wacwiqnax3dnanm20h-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/7lai30gy6z5sn3wsi4snplq7c5g68i7x-ibus-1.5.17.drv': 12 dependencies couldn't be built
error: build of '/nix/store/7lai30gy6z5sn3wsi4snplq7c5g68i7x-ibus-1.5.17.drv' failed
```
