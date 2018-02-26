From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nasm: 2.13.02 -> 2.13.03
Date: Mon, 26 Feb 2018 15:53:07 +0000
Message-ID: <35675.c368548605@nixpkgs.nixlore.dev>
In-Reply-To: <35675@nixpkgs.nixlore.dev>
References: <35675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35675#issuecomment-368548605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35675&attempt_id=e5fc019e-0d9a-4579-bf97-b9d54d5e0843)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/2mxkbsjmqshnjbjjy9d3pllilpf56vpw-nasm-2.13.03
shrinking /nix/store/2mxkbsjmqshnjbjjy9d3pllilpf56vpw-nasm-2.13.03/bin/ndisasm
shrinking /nix/store/2mxkbsjmqshnjbjjy9d3pllilpf56vpw-nasm-2.13.03/bin/nasm
gzipping man pages under /nix/store/2mxkbsjmqshnjbjjy9d3pllilpf56vpw-nasm-2.13.03/share/man/
strip is /nix/store/ggjc1mfsicyq31xlg5d51hl9lc21wxnv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/2mxkbsjmqshnjbjjy9d3pllilpf56vpw-nasm-2.13.03/bin
patching script interpreter paths in /nix/store/2mxkbsjmqshnjbjjy9d3pllilpf56vpw-nasm-2.13.03
checking for references to /build in /nix/store/2mxkbsjmqshnjbjjy9d3pllilpf56vpw-nasm-2.13.03...
/nix/store/2mxkbsjmqshnjbjjy9d3pllilpf56vpw-nasm-2.13.03
```
