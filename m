From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaposix: 33.4.0 -> 34.0.4, add dependencies
Date: Fri, 09 Mar 2018 11:15:33 +0000
Message-ID: <35581.c371785170@nixpkgs.nixlore.dev>
In-Reply-To: <35581@nixpkgs.nixlore.dev>
References: <35581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35581#issuecomment-371785170
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35581&attempt_id=4ec7ba57-33ba-48bd-bdae-4e21bd2d11a3)

Partial log (click to expand)
```
shrinking /nix/store/b8ivhsdzpfgamvg42q2mw6kjv8dk4f0m-lua5.2-posix-34.0.4/lib/lua/5.2/posix/time.so
shrinking /nix/store/b8ivhsdzpfgamvg42q2mw6kjv8dk4f0m-lua5.2-posix-34.0.4/lib/lua/5.2/posix/signal.so
shrinking /nix/store/b8ivhsdzpfgamvg42q2mw6kjv8dk4f0m-lua5.2-posix-34.0.4/lib/lua/5.2/posix/fnmatch.so
shrinking /nix/store/b8ivhsdzpfgamvg42q2mw6kjv8dk4f0m-lua5.2-posix-34.0.4/lib/lua/5.2/posix/ctype.so
shrinking /nix/store/b8ivhsdzpfgamvg42q2mw6kjv8dk4f0m-lua5.2-posix-34.0.4/lib/lua/5.2/posix/grp.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b8ivhsdzpfgamvg42q2mw6kjv8dk4f0m-lua5.2-posix-34.0.4/lib 
patching script interpreter paths in /nix/store/b8ivhsdzpfgamvg42q2mw6kjv8dk4f0m-lua5.2-posix-34.0.4
checking for references to /tmp/nix-build-lua5.2-posix-34.0.4.drv-0 in /nix/store/b8ivhsdzpfgamvg42q2mw6kjv8dk4f0m-lua5.2-posix-34.0.4...
/nix/store/b8ivhsdzpfgamvg42q2mw6kjv8dk4f0m-lua5.2-posix-34.0.4
```
