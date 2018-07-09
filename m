From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-protocols: 1.14 -> 1.15
Date: Mon, 09 Jul 2018 14:33:34 +0000
Message-ID: <43151.c403500272@nixpkgs.nixlore.dev>
In-Reply-To: <43151@nixpkgs.nixlore.dev>
References: <43151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43151#issuecomment-403500272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43151&attempt_id=eb6aa15a-6e1d-48a4-bbde-d679cf66d1d1)

Attempted: wayland-protocols

Partial log (click to expand)
```
 /nix/store/l816bx8lgm0jwb7hzbc105h0fv097zry-coreutils-8.29/bin/install -c -m 644  unstable/text-input/text-input-unstable-v1.xml '/nix/store/b4gybwvc4sfaw6kg2s2zdys14vmb19js-wayland-protocols-1.15/share/wayland-protocols/unstable/text-input'
 /nix/store/l816bx8lgm0jwb7hzbc105h0fv097zry-coreutils-8.29/bin/mkdir -p '/nix/store/b4gybwvc4sfaw6kg2s2zdys14vmb19js-wayland-protocols-1.15/share/wayland-protocols/unstable/xwayland-keyboard-grab'
 /nix/store/l816bx8lgm0jwb7hzbc105h0fv097zry-coreutils-8.29/bin/install -c -m 644  unstable/xwayland-keyboard-grab/xwayland-keyboard-grab-unstable-v1.xml '/nix/store/b4gybwvc4sfaw6kg2s2zdys14vmb19js-wayland-protocols-1.15/share/wayland-protocols/unstable/xwayland-keyboard-grab'
make[1]: Leaving directory '/build/wayland-protocols-1.15'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/b4gybwvc4sfaw6kg2s2zdys14vmb19js-wayland-protocols-1.15
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/b4gybwvc4sfaw6kg2s2zdys14vmb19js-wayland-protocols-1.15
checking for references to /build in /nix/store/b4gybwvc4sfaw6kg2s2zdys14vmb19js-wayland-protocols-1.15...
/nix/store/b4gybwvc4sfaw6kg2s2zdys14vmb19js-wayland-protocols-1.15
```
