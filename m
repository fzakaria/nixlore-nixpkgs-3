From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binaryen: 33 -> 42
Date: Tue, 06 Feb 2018 05:42:59 +0000
Message-ID: <34648.c363317147@nixpkgs.nixlore.dev>
In-Reply-To: <34648@nixpkgs.nixlore.dev>
References: <34648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34648#issuecomment-363317147
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34648&attempt_id=eae92797-8254-41c1-b7c8-118e28a021c9)

Partial log (click to expand)
```
shrinking /nix/store/rx6gaymhrjr9dplc5n1ybx1dhysx0grg-binaryen-42/bin/wasm-reduce
shrinking /nix/store/rx6gaymhrjr9dplc5n1ybx1dhysx0grg-binaryen-42/bin/wasm-metadce
shrinking /nix/store/rx6gaymhrjr9dplc5n1ybx1dhysx0grg-binaryen-42/bin/asm2wasm
shrinking /nix/store/rx6gaymhrjr9dplc5n1ybx1dhysx0grg-binaryen-42/bin/s2wasm
shrinking /nix/store/rx6gaymhrjr9dplc5n1ybx1dhysx0grg-binaryen-42/lib/libbinaryen.so
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rx6gaymhrjr9dplc5n1ybx1dhysx0grg-binaryen-42/lib  /nix/store/rx6gaymhrjr9dplc5n1ybx1dhysx0grg-binaryen-42/bin 
patching script interpreter paths in /nix/store/rx6gaymhrjr9dplc5n1ybx1dhysx0grg-binaryen-42
checking for references to /tmp/nix-build-binaryen-42.drv-0 in /nix/store/rx6gaymhrjr9dplc5n1ybx1dhysx0grg-binaryen-42...
/nix/store/rx6gaymhrjr9dplc5n1ybx1dhysx0grg-binaryen-42
```
