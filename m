From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.evdi: 1.5.0 -> 1.5.0.2
Date: Sun, 25 Mar 2018 20:57:13 +0000
Message-ID: <37791.c376002797@nixpkgs.nixlore.dev>
In-Reply-To: <37791@nixpkgs.nixlore.dev>
References: <37791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37791#issuecomment-376002797
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37791&attempt_id=fb80c647-a328-4064-903b-91e33f2fb1c4)

Attempted: linuxPackages.evdi

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/yxv7p3c0i9lsrklz3p059igp70finbfw-evdi-1.5.0.2
shrinking /nix/store/yxv7p3c0i9lsrklz3p059igp70finbfw-evdi-1.5.0.2/lib/modules/4.14.30/kernel/drivers/gpu/drm/evdi/evdi.ko
wrong ELF type
shrinking /nix/store/yxv7p3c0i9lsrklz3p059igp70finbfw-evdi-1.5.0.2/lib/libevdi.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yxv7p3c0i9lsrklz3p059igp70finbfw-evdi-1.5.0.2/lib
patching script interpreter paths in /nix/store/yxv7p3c0i9lsrklz3p059igp70finbfw-evdi-1.5.0.2
checking for references to /build in /nix/store/yxv7p3c0i9lsrklz3p059igp70finbfw-evdi-1.5.0.2...
wrong ELF type
/nix/store/yxv7p3c0i9lsrklz3p059igp70finbfw-evdi-1.5.0.2
```
