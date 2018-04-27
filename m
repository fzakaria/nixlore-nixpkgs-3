From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] parity: 1.9.5 -> 1.9.7; parity-beta: 1.10.0 -> 1.10.2
Date: Fri, 27 Apr 2018 13:27:28 +0000
Message-ID: <39111.c384969529@nixpkgs.nixlore.dev>
In-Reply-To: <39111@nixpkgs.nixlore.dev>
References: <39111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39111#issuecomment-384969529
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39111&attempt_id=3053ba6a-ff1d-4cd0-a51f-86f14f48dfff)

Attempted: parity, parity-beta

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/d6fi5m2f8lhs41584h8zgypjmp7vh68w-parity-1.9.7
shrinking /nix/store/d6fi5m2f8lhs41584h8zgypjmp7vh68w-parity-1.9.7/bin/librlp_derive.so
shrinking /nix/store/d6fi5m2f8lhs41584h8zgypjmp7vh68w-parity-1.9.7/bin/parity
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/d6fi5m2f8lhs41584h8zgypjmp7vh68w-parity-1.9.7/bin
patching script interpreter paths in /nix/store/d6fi5m2f8lhs41584h8zgypjmp7vh68w-parity-1.9.7
checking for references to /build in /nix/store/d6fi5m2f8lhs41584h8zgypjmp7vh68w-parity-1.9.7...
/nix/store/d6fi5m2f8lhs41584h8zgypjmp7vh68w-parity-1.9.7
/nix/store/sv72xh4ghs0fsd8b69akskhh8p18rm3r-parity-1.10.2
```
