From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] znapzend: 0.17.0 -> 0.18.0
Date: Tue, 17 Apr 2018 01:22:30 +0000
Message-ID: <39029.c381799406@nixpkgs.nixlore.dev>
In-Reply-To: <39029@nixpkgs.nixlore.dev>
References: <39029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39029#issuecomment-381799406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39029&attempt_id=7a69c199-f194-49a1-8420-14beb7f94eec)

Attempted: znapzend

Partial log (click to expand)
```
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h32mm2c9vy1sg0q4abq21lc3nlwgkyb0-znapzend-0.18.0
gzipping man pages under /nix/store/h32mm2c9vy1sg0q4abq21lc3nlwgkyb0-znapzend-0.18.0/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h32mm2c9vy1sg0q4abq21lc3nlwgkyb0-znapzend-0.18.0/lib  /nix/store/h32mm2c9vy1sg0q4abq21lc3nlwgkyb0-znapzend-0.18.0/bin
patching script interpreter paths in /nix/store/h32mm2c9vy1sg0q4abq21lc3nlwgkyb0-znapzend-0.18.0
checking for references to /build in /nix/store/h32mm2c9vy1sg0q4abq21lc3nlwgkyb0-znapzend-0.18.0...
/nix/store/h32mm2c9vy1sg0q4abq21lc3nlwgkyb0-znapzend-0.18.0
```
