From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: 42 -> 44
Date: Thu, 08 Mar 2018 15:44:04 +0000
Message-ID: <36477.c371526448@nixpkgs.nixlore.dev>
In-Reply-To: <36477@nixpkgs.nixlore.dev>
References: <36477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36477#issuecomment-371526448
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36477&attempt_id=7e8c459b-1375-48cb-a404-d2d005309b98)

Partial log (click to expand)
```
shrinking /nix/store/1vkah592g2qsd97hnx0g9w7sgayf8zwv-binaryen-44/bin/wasm-merge
shrinking /nix/store/1vkah592g2qsd97hnx0g9w7sgayf8zwv-binaryen-44/bin/wasm-metadce
shrinking /nix/store/1vkah592g2qsd97hnx0g9w7sgayf8zwv-binaryen-44/bin/wasm-as
shrinking /nix/store/1vkah592g2qsd97hnx0g9w7sgayf8zwv-binaryen-44/bin/wasm-reduce
shrinking /nix/store/1vkah592g2qsd97hnx0g9w7sgayf8zwv-binaryen-44/lib/libbinaryen.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1vkah592g2qsd97hnx0g9w7sgayf8zwv-binaryen-44/lib  /nix/store/1vkah592g2qsd97hnx0g9w7sgayf8zwv-binaryen-44/bin 
patching script interpreter paths in /nix/store/1vkah592g2qsd97hnx0g9w7sgayf8zwv-binaryen-44
checking for references to /tmp/nix-build-binaryen-44.drv-0 in /nix/store/1vkah592g2qsd97hnx0g9w7sgayf8zwv-binaryen-44...
/nix/store/1vkah592g2qsd97hnx0g9w7sgayf8zwv-binaryen-44
```
