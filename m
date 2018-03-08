From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: 42 -> 44
Date: Thu, 08 Mar 2018 15:44:46 +0000
Message-ID: <36477.c371526684@nixpkgs.nixlore.dev>
In-Reply-To: <36477@nixpkgs.nixlore.dev>
References: <36477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36477#issuecomment-371526684
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36477&attempt_id=fc4fd053-bcfa-4515-aa1c-af4c3cdef723)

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
