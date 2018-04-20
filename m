From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: 45 -> 46
Date: Fri, 20 Apr 2018 20:06:00 +0000
Message-ID: <39281.c383207599@nixpkgs.nixlore.dev>
In-Reply-To: <39281@nixpkgs.nixlore.dev>
References: <39281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39281#issuecomment-383207599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39281&attempt_id=847c8a5c-64f4-4069-843a-e6ed853562b5)

Attempted: binaryen

Partial log (click to expand)
```
shrinking /nix/store/k24xl36jzwwladgfbzasm3w34imkandf-binaryen-46/bin/wasm-metadce
shrinking /nix/store/k24xl36jzwwladgfbzasm3w34imkandf-binaryen-46/bin/wasm-merge
shrinking /nix/store/k24xl36jzwwladgfbzasm3w34imkandf-binaryen-46/bin/wasm-opt
shrinking /nix/store/k24xl36jzwwladgfbzasm3w34imkandf-binaryen-46/bin/wasm-shell
shrinking /nix/store/k24xl36jzwwladgfbzasm3w34imkandf-binaryen-46/lib/libbinaryen.so
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k24xl36jzwwladgfbzasm3w34imkandf-binaryen-46/lib  /nix/store/k24xl36jzwwladgfbzasm3w34imkandf-binaryen-46/bin
patching script interpreter paths in /nix/store/k24xl36jzwwladgfbzasm3w34imkandf-binaryen-46
checking for references to /build in /nix/store/k24xl36jzwwladgfbzasm3w34imkandf-binaryen-46...
/nix/store/k24xl36jzwwladgfbzasm3w34imkandf-binaryen-46
```
