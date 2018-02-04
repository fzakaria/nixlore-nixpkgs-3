From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-integration: Fix font style name bug with Qt >= 5.8
Date: Sun, 04 Feb 2018 19:40:15 +0000
Message-ID: <34526.c362933373@nixpkgs.nixlore.dev>
In-Reply-To: <34526@nixpkgs.nixlore.dev>
References: <34526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34526#issuecomment-362933373
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34526&attempt_id=191672ae-9b9a-4f70-8e01-5b530940423c)

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vg3zh6yl90cylr2caq7hx5l79b2gxc1r-plasma-integration-5.11.5
shrinking /nix/store/vg3zh6yl90cylr2caq7hx5l79b2gxc1r-plasma-integration-5.11.5/lib/qt-5.10/plugins/platformthemes/KDEPlasmaPlatformTheme.so
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vg3zh6yl90cylr2caq7hx5l79b2gxc1r-plasma-integration-5.11.5/lib
patching script interpreter paths in /nix/store/vg3zh6yl90cylr2caq7hx5l79b2gxc1r-plasma-integration-5.11.5
checking for references to /build in /nix/store/vg3zh6yl90cylr2caq7hx5l79b2gxc1r-plasma-integration-5.11.5...
postPatchMkspecs
/nix/store/vg3zh6yl90cylr2caq7hx5l79b2gxc1r-plasma-integration-5.11.5
```
