From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: 42 -> 44
Date: Mon, 26 Feb 2018 02:06:11 +0000
Message-ID: <35559.c368369720@nixpkgs.nixlore.dev>
In-Reply-To: <35559@nixpkgs.nixlore.dev>
References: <35559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35559#issuecomment-368369720
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35559&attempt_id=0faedfcf-32be-4ff9-a53b-42f642913441)

Partial log (click to expand)
```
-- Installing: /nix/store/xh5mnkpdz0zyf29qnpnjf6sg87w1261r-binaryen-44/bin/wasm-emscripten-finalize
-- Installing: /nix/store/xh5mnkpdz0zyf29qnpnjf6sg87w1261r-binaryen-44/bin/wasm-as
-- Installing: /nix/store/xh5mnkpdz0zyf29qnpnjf6sg87w1261r-binaryen-44/bin/wasm-dis
-- Installing: /nix/store/xh5mnkpdz0zyf29qnpnjf6sg87w1261r-binaryen-44/bin/wasm-ctor-eval
-- Installing: /nix/store/xh5mnkpdz0zyf29qnpnjf6sg87w1261r-binaryen-44/bin/wasm-reduce
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xh5mnkpdz0zyf29qnpnjf6sg87w1261r-binaryen-44/lib  /nix/store/xh5mnkpdz0zyf29qnpnjf6sg87w1261r-binaryen-44/bin
patching script interpreter paths in /nix/store/xh5mnkpdz0zyf29qnpnjf6sg87w1261r-binaryen-44
/nix/store/xh5mnkpdz0zyf29qnpnjf6sg87w1261r-binaryen-44
```
