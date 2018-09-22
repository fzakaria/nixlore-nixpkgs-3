From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: 5.2.3 -> 5.2.4
Date: Sat, 22 Sep 2018 16:35:38 +0000
Message-ID: <47126.c423756465@nixpkgs.nixlore.dev>
In-Reply-To: <47126@nixpkgs.nixlore.dev>
References: <47126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47126#issuecomment-423756465
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47126&attempt_id=46d3f70d-c6f1-4eec-a00b-4e0841dd7f19)

Attempted: lua

Partial log (click to expand)
```
cd src && cp -d liblua.5.2.4.dylib /nix/store/jn4cqfhqikdk0p71ickylaym2z60gc7h-lua-5.2.4/lib
cd doc && cp -d lua.1 luac.1 /nix/store/jn4cqfhqikdk0p71ickylaym2z60gc7h-lua-5.2.4/share/man/man1
ln -s -f liblua.5.2.4.dylib /nix/store/jn4cqfhqikdk0p71ickylaym2z60gc7h-lua-5.2.4/lib/liblua.5.2.dylib
ln -s -f liblua.5.2.dylib /nix/store/jn4cqfhqikdk0p71ickylaym2z60gc7h-lua-5.2.4/lib/liblua.dylib
post-installation fixup
gzipping man pages under /nix/store/jn4cqfhqikdk0p71ickylaym2z60gc7h-lua-5.2.4/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jn4cqfhqikdk0p71ickylaym2z60gc7h-lua-5.2.4/lib  /nix/store/jn4cqfhqikdk0p71ickylaym2z60gc7h-lua-5.2.4/bin
patching script interpreter paths in /nix/store/jn4cqfhqikdk0p71ickylaym2z60gc7h-lua-5.2.4
/nix/store/jn4cqfhqikdk0p71ickylaym2z60gc7h-lua-5.2.4
```
