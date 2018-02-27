From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liblo: 0.26 -> 0.29
Date: Tue, 27 Feb 2018 05:42:56 +0000
Message-ID: <35780.c368754438@nixpkgs.nixlore.dev>
In-Reply-To: <35780@nixpkgs.nixlore.dev>
References: <35780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35780#issuecomment-368754438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35780&attempt_id=3cbfdc5d-7f94-4de9-9908-983b4ba2acde)

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0amg4f7rhs5g5p8gpngzn5ziamlyjfim-liblo-0.29
shrinking /nix/store/0amg4f7rhs5g5p8gpngzn5ziamlyjfim-liblo-0.29/bin/oscsendfile
shrinking /nix/store/0amg4f7rhs5g5p8gpngzn5ziamlyjfim-liblo-0.29/bin/oscdump
shrinking /nix/store/0amg4f7rhs5g5p8gpngzn5ziamlyjfim-liblo-0.29/bin/oscsend
shrinking /nix/store/0amg4f7rhs5g5p8gpngzn5ziamlyjfim-liblo-0.29/lib/liblo.so.7.3.0
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0amg4f7rhs5g5p8gpngzn5ziamlyjfim-liblo-0.29/lib  /nix/store/0amg4f7rhs5g5p8gpngzn5ziamlyjfim-liblo-0.29/bin
patching script interpreter paths in /nix/store/0amg4f7rhs5g5p8gpngzn5ziamlyjfim-liblo-0.29
checking for references to /build in /nix/store/0amg4f7rhs5g5p8gpngzn5ziamlyjfim-liblo-0.29...
/nix/store/0amg4f7rhs5g5p8gpngzn5ziamlyjfim-liblo-0.29
```
