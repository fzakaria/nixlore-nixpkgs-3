From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: 42 -> 44
Date: Mon, 26 Feb 2018 02:01:41 +0000
Message-ID: <35559.c368369164@nixpkgs.nixlore.dev>
In-Reply-To: <35559@nixpkgs.nixlore.dev>
References: <35559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35559#issuecomment-368369164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35559&attempt_id=919dc457-5a3c-4899-b3f3-70792c363c1f)

Partial log (click to expand)
```
shrinking /nix/store/x1mq8shwm3gsx8mprxkhrx3cl99pw5fc-binaryen-44/bin/wasm-metadce
shrinking /nix/store/x1mq8shwm3gsx8mprxkhrx3cl99pw5fc-binaryen-44/bin/wasm-merge
shrinking /nix/store/x1mq8shwm3gsx8mprxkhrx3cl99pw5fc-binaryen-44/bin/wasm-opt
shrinking /nix/store/x1mq8shwm3gsx8mprxkhrx3cl99pw5fc-binaryen-44/bin/wasm-shell
shrinking /nix/store/x1mq8shwm3gsx8mprxkhrx3cl99pw5fc-binaryen-44/lib/libbinaryen.so
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/x1mq8shwm3gsx8mprxkhrx3cl99pw5fc-binaryen-44/lib  /nix/store/x1mq8shwm3gsx8mprxkhrx3cl99pw5fc-binaryen-44/bin
patching script interpreter paths in /nix/store/x1mq8shwm3gsx8mprxkhrx3cl99pw5fc-binaryen-44
checking for references to /build in /nix/store/x1mq8shwm3gsx8mprxkhrx3cl99pw5fc-binaryen-44...
/nix/store/x1mq8shwm3gsx8mprxkhrx3cl99pw5fc-binaryen-44
```
