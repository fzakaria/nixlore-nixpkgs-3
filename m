From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libinput: 1.12.2 -> 1.12.3
Date: Mon, 19 Nov 2018 11:32:30 +0000
Message-ID: <50701.c439863078@nixpkgs.nixlore.dev>
In-Reply-To: <50701@nixpkgs.nixlore.dev>
References: <50701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50701#issuecomment-439863078
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50701&attempt_id=1f4665ab-8b45-4c2e-aa0e-c127c88109e3)

Attempted: libinput

Partial log (click to expand)
```
shrinking /nix/store/kpbs695yhjidf6vff9gakm772cgf9dzf-gobject-introspection-1.56.0-dev/bin/g-ir-compiler
gzipping man pages under /nix/store/kpbs695yhjidf6vff9gakm772cgf9dzf-gobject-introspection-1.56.0-dev/share/man/
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kpbs695yhjidf6vff9gakm772cgf9dzf-gobject-introspection-1.56.0-dev/lib  /nix/store/kpbs695yhjidf6vff9gakm772cgf9dzf-gobject-introspection-1.56.0-dev/bin
patching script interpreter paths in /nix/store/kpbs695yhjidf6vff9gakm772cgf9dzf-gobject-introspection-1.56.0-dev
checking for references to /build/ in /nix/store/kpbs695yhjidf6vff9gakm772cgf9dzf-gobject-introspection-1.56.0-dev...
cannot build derivation '/nix/store/n0xjqffvfabjljq2n64jrn6inz2nc9y7-libgudev-232.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6hc9kcz3gy23db04wrbxayzgwv0j5km3-libwacom-0.31.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ysjlbxisq3xcm821zvyn8vk4kcjlpg7c-libinput-1.12.3.drv': 3 dependencies couldn't be built
error: build of '/nix/store/ysjlbxisq3xcm821zvyn8vk4kcjlpg7c-libinput-1.12.3.drv' failed
```
