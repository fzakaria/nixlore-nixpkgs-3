From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: 44 -> 45
Date: Sun, 01 Apr 2018 01:59:12 +0000
Message-ID: <38279.c377737084@nixpkgs.nixlore.dev>
In-Reply-To: <38279@nixpkgs.nixlore.dev>
References: <38279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38279#issuecomment-377737084
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38279&attempt_id=45b2ffdd-8f7c-4fd6-abc2-c84c134970bc)

Attempted: binaryen

Partial log (click to expand)
```
shrinking /nix/store/9ma4xlza15mrxdrh86yw9g48fa8i9mvg-binaryen-45/bin/wasm-metadce
shrinking /nix/store/9ma4xlza15mrxdrh86yw9g48fa8i9mvg-binaryen-45/bin/wasm-merge
shrinking /nix/store/9ma4xlza15mrxdrh86yw9g48fa8i9mvg-binaryen-45/bin/wasm-opt
shrinking /nix/store/9ma4xlza15mrxdrh86yw9g48fa8i9mvg-binaryen-45/bin/wasm-shell
shrinking /nix/store/9ma4xlza15mrxdrh86yw9g48fa8i9mvg-binaryen-45/lib/libbinaryen.so
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9ma4xlza15mrxdrh86yw9g48fa8i9mvg-binaryen-45/lib  /nix/store/9ma4xlza15mrxdrh86yw9g48fa8i9mvg-binaryen-45/bin
patching script interpreter paths in /nix/store/9ma4xlza15mrxdrh86yw9g48fa8i9mvg-binaryen-45
checking for references to /build in /nix/store/9ma4xlza15mrxdrh86yw9g48fa8i9mvg-binaryen-45...
/nix/store/9ma4xlza15mrxdrh86yw9g48fa8i9mvg-binaryen-45
```
