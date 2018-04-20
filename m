From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: 45 -> 46
Date: Fri, 20 Apr 2018 20:16:55 +0000
Message-ID: <39281.c383210432@nixpkgs.nixlore.dev>
In-Reply-To: <39281@nixpkgs.nixlore.dev>
References: <39281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39281#issuecomment-383210432
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39281&attempt_id=e5621045-4acc-47e2-b0ae-8b3ddde8efc4)

Attempted: binaryen

Partial log (click to expand)
```
-- Installing: /nix/store/259ly1x6aha8zxnz9n77jlslz01wb82f-binaryen-46/bin/wasm-emscripten-finalize
-- Installing: /nix/store/259ly1x6aha8zxnz9n77jlslz01wb82f-binaryen-46/bin/wasm-as
-- Installing: /nix/store/259ly1x6aha8zxnz9n77jlslz01wb82f-binaryen-46/bin/wasm-dis
-- Installing: /nix/store/259ly1x6aha8zxnz9n77jlslz01wb82f-binaryen-46/bin/wasm-ctor-eval
-- Installing: /nix/store/259ly1x6aha8zxnz9n77jlslz01wb82f-binaryen-46/bin/wasm-reduce
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/259ly1x6aha8zxnz9n77jlslz01wb82f-binaryen-46/lib  /nix/store/259ly1x6aha8zxnz9n77jlslz01wb82f-binaryen-46/bin
patching script interpreter paths in /nix/store/259ly1x6aha8zxnz9n77jlslz01wb82f-binaryen-46
/nix/store/259ly1x6aha8zxnz9n77jlslz01wb82f-binaryen-46
```
