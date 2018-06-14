From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsixel: 1.7.3 -> 1.8.1
Date: Thu, 14 Jun 2018 12:34:20 +0000
Message-ID: <42005.c397277789@nixpkgs.nixlore.dev>
In-Reply-To: <42005@nixpkgs.nixlore.dev>
References: <42005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42005#issuecomment-397277789
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42005&attempt_id=74b5d09d-674e-401b-a916-6192ccac6930)

Attempted: libsixel

Partial log (click to expand)
```
shrinking /nix/store/vs00r8a0hzax8pydyrmkhiv4wissl25c-libsixel-1.8.1/bin/sixel2png
shrinking /nix/store/vs00r8a0hzax8pydyrmkhiv4wissl25c-libsixel-1.8.1/bin/img2sixel
shrinking /nix/store/vs00r8a0hzax8pydyrmkhiv4wissl25c-libsixel-1.8.1/lib/libsixel.so.1.0.6
gzipping man pages under /nix/store/vs00r8a0hzax8pydyrmkhiv4wissl25c-libsixel-1.8.1/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vs00r8a0hzax8pydyrmkhiv4wissl25c-libsixel-1.8.1/lib  /nix/store/vs00r8a0hzax8pydyrmkhiv4wissl25c-libsixel-1.8.1/bin
patching script interpreter paths in /nix/store/vs00r8a0hzax8pydyrmkhiv4wissl25c-libsixel-1.8.1
/nix/store/vs00r8a0hzax8pydyrmkhiv4wissl25c-libsixel-1.8.1/bin/libsixel-config: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/vs00r8a0hzax8pydyrmkhiv4wissl25c-libsixel-1.8.1...
/nix/store/vs00r8a0hzax8pydyrmkhiv4wissl25c-libsixel-1.8.1
```
