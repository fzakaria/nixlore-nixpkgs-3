From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_pulseaudio:_11.1_=E2=86=92_12.2?=
Date: Sun, 08 Jul 2018 00:41:41 +0000
Message-ID: <43160.c403252696@nixpkgs.nixlore.dev>
In-Reply-To: <43160@nixpkgs.nixlore.dev>
References: <43160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43160#issuecomment-403252696
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43160&attempt_id=00b3f48f-0fc7-47fb-8ea8-d69b0d9903a5)

Attempted: pulseaudio

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/ww490x9qn84nqinh7zx258s659w4qgwj-pulseaudio-12.0
/nix/store/ww490x9qn84nqinh7zx258s659w4qgwj-pulseaudio-12.0/bin/padsp: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
/nix/store/ww490x9qn84nqinh7zx258s659w4qgwj-pulseaudio-12.0/bin/esdcompat: interpreter directive changed from "/bin/sh" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/sh"
checking for references to /tmp/nix-build-pulseaudio-12.0.drv-0 in /nix/store/ww490x9qn84nqinh7zx258s659w4qgwj-pulseaudio-12.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/akjsb966r2y6wh6i4g64vwvpidbgy4nc-pulseaudio-12.0-dev
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/akjsb966r2y6wh6i4g64vwvpidbgy4nc-pulseaudio-12.0-dev/lib 
patching script interpreter paths in /nix/store/akjsb966r2y6wh6i4g64vwvpidbgy4nc-pulseaudio-12.0-dev
checking for references to /tmp/nix-build-pulseaudio-12.0.drv-0 in /nix/store/akjsb966r2y6wh6i4g64vwvpidbgy4nc-pulseaudio-12.0-dev...
/nix/store/ww490x9qn84nqinh7zx258s659w4qgwj-pulseaudio-12.0
```
