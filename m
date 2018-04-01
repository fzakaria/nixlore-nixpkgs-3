From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: 44 -> 45
Date: Sun, 01 Apr 2018 01:58:32 +0000
Message-ID: <38279.c377737052@nixpkgs.nixlore.dev>
In-Reply-To: <38279@nixpkgs.nixlore.dev>
References: <38279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38279#issuecomment-377737052
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38279&attempt_id=0efa3a36-0f96-4f27-8427-95d7631b9880)

Attempted: binaryen

Partial log (click to expand)
```
shrinking /nix/store/vqjm60x3syaf55njww7a4g4dq7r0x6qy-binaryen-45/bin/wasm-merge
shrinking /nix/store/vqjm60x3syaf55njww7a4g4dq7r0x6qy-binaryen-45/bin/wasm-metadce
shrinking /nix/store/vqjm60x3syaf55njww7a4g4dq7r0x6qy-binaryen-45/bin/wasm-as
shrinking /nix/store/vqjm60x3syaf55njww7a4g4dq7r0x6qy-binaryen-45/bin/wasm-reduce
shrinking /nix/store/vqjm60x3syaf55njww7a4g4dq7r0x6qy-binaryen-45/lib/libbinaryen.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/vqjm60x3syaf55njww7a4g4dq7r0x6qy-binaryen-45/lib  /nix/store/vqjm60x3syaf55njww7a4g4dq7r0x6qy-binaryen-45/bin
patching script interpreter paths in /nix/store/vqjm60x3syaf55njww7a4g4dq7r0x6qy-binaryen-45
checking for references to /tmp/nix-build-binaryen-45.drv-0 in /nix/store/vqjm60x3syaf55njww7a4g4dq7r0x6qy-binaryen-45...
/nix/store/vqjm60x3syaf55njww7a4g4dq7r0x6qy-binaryen-45
```
