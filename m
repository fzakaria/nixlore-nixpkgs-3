From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: 42 -> 44
Date: Thu, 08 Mar 2018 15:44:22 +0000
Message-ID: <36477.c371526560@nixpkgs.nixlore.dev>
In-Reply-To: <36477@nixpkgs.nixlore.dev>
References: <36477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36477#issuecomment-371526560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36477&attempt_id=16dd2b73-1c73-4645-b29b-6a114826d9e2)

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
