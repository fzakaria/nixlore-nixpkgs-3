From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: 42 -> 44
Date: Mon, 26 Feb 2018 02:06:05 +0000
Message-ID: <35559.c368369701@nixpkgs.nixlore.dev>
In-Reply-To: <35559@nixpkgs.nixlore.dev>
References: <35559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35559#issuecomment-368369701
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35559&attempt_id=d1247b2b-2124-4d10-9ba9-999eb856b48d)

Partial log (click to expand)
```
shrinking /nix/store/1vkah592g2qsd97hnx0g9w7sgayf8zwv-binaryen-44/bin/wasm-emscripten-finalize
shrinking /nix/store/1vkah592g2qsd97hnx0g9w7sgayf8zwv-binaryen-44/bin/wasm-metadce
shrinking /nix/store/1vkah592g2qsd97hnx0g9w7sgayf8zwv-binaryen-44/bin/asm2wasm
shrinking /nix/store/1vkah592g2qsd97hnx0g9w7sgayf8zwv-binaryen-44/bin/s2wasm
shrinking /nix/store/1vkah592g2qsd97hnx0g9w7sgayf8zwv-binaryen-44/lib/libbinaryen.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1vkah592g2qsd97hnx0g9w7sgayf8zwv-binaryen-44/lib  /nix/store/1vkah592g2qsd97hnx0g9w7sgayf8zwv-binaryen-44/bin 
patching script interpreter paths in /nix/store/1vkah592g2qsd97hnx0g9w7sgayf8zwv-binaryen-44
checking for references to /tmp/nix-build-binaryen-44.drv-0 in /nix/store/1vkah592g2qsd97hnx0g9w7sgayf8zwv-binaryen-44...
/nix/store/1vkah592g2qsd97hnx0g9w7sgayf8zwv-binaryen-44
```
