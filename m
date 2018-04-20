From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: 45 -> 46
Date: Fri, 20 Apr 2018 20:06:01 +0000
Message-ID: <39281.c383207600@nixpkgs.nixlore.dev>
In-Reply-To: <39281@nixpkgs.nixlore.dev>
References: <39281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39281#issuecomment-383207600
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39281&attempt_id=f6bd1e6e-b5aa-4e8e-b9c3-86b5d0bbdff9)

Attempted: binaryen

Partial log (click to expand)
```
shrinking /nix/store/7qnra6h2jspknh7hzmf25i7qmqkdagy5-binaryen-46/bin/wasm-emscripten-finalize
shrinking /nix/store/7qnra6h2jspknh7hzmf25i7qmqkdagy5-binaryen-46/bin/wasm-as
shrinking /nix/store/7qnra6h2jspknh7hzmf25i7qmqkdagy5-binaryen-46/bin/wasm-dis
shrinking /nix/store/7qnra6h2jspknh7hzmf25i7qmqkdagy5-binaryen-46/bin/wasm-ctor-eval
shrinking /nix/store/7qnra6h2jspknh7hzmf25i7qmqkdagy5-binaryen-46/bin/wasm-reduce
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7qnra6h2jspknh7hzmf25i7qmqkdagy5-binaryen-46/lib  /nix/store/7qnra6h2jspknh7hzmf25i7qmqkdagy5-binaryen-46/bin
patching script interpreter paths in /nix/store/7qnra6h2jspknh7hzmf25i7qmqkdagy5-binaryen-46
checking for references to /build in /nix/store/7qnra6h2jspknh7hzmf25i7qmqkdagy5-binaryen-46...
/nix/store/7qnra6h2jspknh7hzmf25i7qmqkdagy5-binaryen-46
```
