From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5.1: fix broken source fetch
Date: Sat, 19 May 2018 15:25:26 +0000
Message-ID: <40748.c390412255@nixpkgs.nixlore.dev>
In-Reply-To: <40748@nixpkgs.nixlore.dev>
References: <40748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40748#issuecomment-390412255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40748&attempt_id=d4e3cfe2-7ee9-4a98-a0f5-ea1b3db0bde1)

Attempted: lua5_1

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/jwwmxyz174sjia9p01h3mxql8pqvdq1s-lua-5.1.5
shrinking /nix/store/jwwmxyz174sjia9p01h3mxql8pqvdq1s-lua-5.1.5/bin/lua
shrinking /nix/store/jwwmxyz174sjia9p01h3mxql8pqvdq1s-lua-5.1.5/bin/luac
shrinking /nix/store/jwwmxyz174sjia9p01h3mxql8pqvdq1s-lua-5.1.5/lib/liblua.so.5.1.5
gzipping man pages under /nix/store/jwwmxyz174sjia9p01h3mxql8pqvdq1s-lua-5.1.5/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jwwmxyz174sjia9p01h3mxql8pqvdq1s-lua-5.1.5/lib  /nix/store/jwwmxyz174sjia9p01h3mxql8pqvdq1s-lua-5.1.5/bin
patching script interpreter paths in /nix/store/jwwmxyz174sjia9p01h3mxql8pqvdq1s-lua-5.1.5
checking for references to /build in /nix/store/jwwmxyz174sjia9p01h3mxql8pqvdq1s-lua-5.1.5...
/nix/store/jwwmxyz174sjia9p01h3mxql8pqvdq1s-lua-5.1.5
```
