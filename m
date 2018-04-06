From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: 1.19.2 -> 1.20.0
Date: Fri, 06 Apr 2018 18:25:04 +0000
Message-ID: <38520.c379336990@nixpkgs.nixlore.dev>
In-Reply-To: <38520@nixpkgs.nixlore.dev>
References: <38520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38520#issuecomment-379336990
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38520&attempt_id=63694d60-a2b3-43be-916e-cb67caf52995)

Attempted: libuv

Partial log (click to expand)
```
 /nix/store/c8bwnx988ckbw2igggv41s1mbd0v743m-coreutils-8.29/bin/install -c -m 644 libuv.pc '/nix/store/sh41c4g65pgi836agnk0wpjkbgk8xhr3-libuv-1.20.0/lib/pkgconfig'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sh41c4g65pgi836agnk0wpjkbgk8xhr3-libuv-1.20.0
shrinking /nix/store/sh41c4g65pgi836agnk0wpjkbgk8xhr3-libuv-1.20.0/lib/libuv.so.1.0.0
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/sh41c4g65pgi836agnk0wpjkbgk8xhr3-libuv-1.20.0/lib
patching script interpreter paths in /nix/store/sh41c4g65pgi836agnk0wpjkbgk8xhr3-libuv-1.20.0
checking for references to /build in /nix/store/sh41c4g65pgi836agnk0wpjkbgk8xhr3-libuv-1.20.0...
/nix/store/sh41c4g65pgi836agnk0wpjkbgk8xhr3-libuv-1.20.0
```
