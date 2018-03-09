From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaposix: 33.4.0 -> 34.0.4, add dependencies
Date: Fri, 09 Mar 2018 11:15:16 +0000
Message-ID: <35581.c371785104@nixpkgs.nixlore.dev>
In-Reply-To: <35581@nixpkgs.nixlore.dev>
References: <35581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35581#issuecomment-371785104
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35581&attempt_id=6f7da707-5d37-4214-a0c6-0f30f017fd3b)

Partial log (click to expand)
```
shrinking /nix/store/ram1y3jsw9nsgbifzpwpcikbf7mz8l72-lua5.2-posix-34.0.4/lib/lua/5.2/posix/ctype.so
shrinking /nix/store/ram1y3jsw9nsgbifzpwpcikbf7mz8l72-lua5.2-posix-34.0.4/lib/lua/5.2/posix/unistd.so
shrinking /nix/store/ram1y3jsw9nsgbifzpwpcikbf7mz8l72-lua5.2-posix-34.0.4/lib/lua/5.2/posix/stdio.so
shrinking /nix/store/ram1y3jsw9nsgbifzpwpcikbf7mz8l72-lua5.2-posix-34.0.4/lib/lua/5.2/posix/libgen.so
shrinking /nix/store/ram1y3jsw9nsgbifzpwpcikbf7mz8l72-lua5.2-posix-34.0.4/lib/lua/5.2/posix/poll.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ram1y3jsw9nsgbifzpwpcikbf7mz8l72-lua5.2-posix-34.0.4/lib
patching script interpreter paths in /nix/store/ram1y3jsw9nsgbifzpwpcikbf7mz8l72-lua5.2-posix-34.0.4
checking for references to /build in /nix/store/ram1y3jsw9nsgbifzpwpcikbf7mz8l72-lua5.2-posix-34.0.4...
/nix/store/ram1y3jsw9nsgbifzpwpcikbf7mz8l72-lua5.2-posix-34.0.4
```
