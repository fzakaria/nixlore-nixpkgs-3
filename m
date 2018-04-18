From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] parity: 1.9.5 -> 1.9.7; parity-beta: 1.10.0 -> 1.10.2
Date: Wed, 18 Apr 2018 15:26:57 +0000
Message-ID: <39111.c382427123@nixpkgs.nixlore.dev>
In-Reply-To: <39111@nixpkgs.nixlore.dev>
References: <39111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39111#issuecomment-382427123
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39111&attempt_id=ab28d705-7448-44b7-bb28-9f0b78b7d88d)

Attempted: parity, parity-beta

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nq4fzv8g7jxhf1sawrchlqgabdwsgdyi-parity-1.9.6
shrinking /nix/store/nq4fzv8g7jxhf1sawrchlqgabdwsgdyi-parity-1.9.6/bin/librlp_derive.so
shrinking /nix/store/nq4fzv8g7jxhf1sawrchlqgabdwsgdyi-parity-1.9.6/bin/parity
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nq4fzv8g7jxhf1sawrchlqgabdwsgdyi-parity-1.9.6/bin
patching script interpreter paths in /nix/store/nq4fzv8g7jxhf1sawrchlqgabdwsgdyi-parity-1.9.6
checking for references to /build in /nix/store/nq4fzv8g7jxhf1sawrchlqgabdwsgdyi-parity-1.9.6...
/nix/store/nq4fzv8g7jxhf1sawrchlqgabdwsgdyi-parity-1.9.6
/nix/store/d736gscllnhwqbxidsby0ayq67nbi5nz-parity-1.10.1
```
