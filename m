From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Init libbraiding and libhomfly
Date: Sun, 05 Aug 2018 15:03:28 +0000
Message-ID: <44506.c410526108@nixpkgs.nixlore.dev>
In-Reply-To: <44506@nixpkgs.nixlore.dev>
References: <44506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44506#issuecomment-410526108
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44506&attempt_id=d88d9b40-a0a8-4c62-ac79-f957d18f12f1)

Attempted: libbraiding, libhomfly

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/lpdpkscm333yxk2r8m4x2adb6g0q3cs3-libbraiding-1.0
shrinking /nix/store/lpdpkscm333yxk2r8m4x2adb6g0q3cs3-libbraiding-1.0/lib/libbraiding.so.0.0.0
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lpdpkscm333yxk2r8m4x2adb6g0q3cs3-libbraiding-1.0/lib
patching script interpreter paths in /nix/store/lpdpkscm333yxk2r8m4x2adb6g0q3cs3-libbraiding-1.0
checking for references to /build in /nix/store/lpdpkscm333yxk2r8m4x2adb6g0q3cs3-libbraiding-1.0...
/nix/store/lpdpkscm333yxk2r8m4x2adb6g0q3cs3-libbraiding-1.0
/nix/store/z5n2wxvfc2fjsny7jj9szpl70jrnm9bp-llibhomfly-1.02r5
```
