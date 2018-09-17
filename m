From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] brotli: ensure CMAKE_SYSTEM_NAME=Windows on mingw cross builds
Date: Mon, 17 Sep 2018 19:44:27 +0000
Message-ID: <46773.c422145043@nixpkgs.nixlore.dev>
In-Reply-To: <46773@nixpkgs.nixlore.dev>
References: <46773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46773#issuecomment-422145043
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46773&attempt_id=4996cd0e-8ee4-4688-8c61-9539479186a8)

Attempted: pkgs.pkgsCross.mingwW64.brotli

Partial log (click to expand)
```
x86_64-pc-mingw32-strip is /nix/store/hhz6hd6ykdbaxlpdbd227sqn3z44bcvf-x86_64-pc-mingw32-binutils-2.30/bin/x86_64-pc-mingw32-strip
stripping (with command x86_64-pc-mingw32-strip and flags -S) in /nix/store/kn22gady26r5fpdz35965dixsxxwqk0n-brotli-1.0.5-x86_64-pc-mingw32/bin
patching script interpreter paths in /nix/store/kn22gady26r5fpdz35965dixsxxwqk0n-brotli-1.0.5-x86_64-pc-mingw32
x86_64-pc-mingw32-strip is /nix/store/hhz6hd6ykdbaxlpdbd227sqn3z44bcvf-x86_64-pc-mingw32-binutils-2.30/bin/x86_64-pc-mingw32-strip
stripping (with command x86_64-pc-mingw32-strip and flags -S) in /nix/store/bz6w6lwkw32qmzjhz4p9d2k23x2pgwil-brotli-1.0.5-x86_64-pc-mingw32-dev/lib
patching script interpreter paths in /nix/store/bz6w6lwkw32qmzjhz4p9d2k23x2pgwil-brotli-1.0.5-x86_64-pc-mingw32-dev
x86_64-pc-mingw32-strip is /nix/store/hhz6hd6ykdbaxlpdbd227sqn3z44bcvf-x86_64-pc-mingw32-binutils-2.30/bin/x86_64-pc-mingw32-strip
stripping (with command x86_64-pc-mingw32-strip and flags -S) in /nix/store/2n2dgnwf6ynaprcpx9lwrpfma5sagjwz-brotli-1.0.5-x86_64-pc-mingw32-lib/lib
patching script interpreter paths in /nix/store/2n2dgnwf6ynaprcpx9lwrpfma5sagjwz-brotli-1.0.5-x86_64-pc-mingw32-lib
/nix/store/kn22gady26r5fpdz35965dixsxxwqk0n-brotli-1.0.5-x86_64-pc-mingw32
```
