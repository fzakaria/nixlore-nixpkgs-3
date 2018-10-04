From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babeld: 1.8.2 -> 1.8.3
Date: Thu, 04 Oct 2018 06:20:33 +0000
Message-ID: <47850.c426898676@nixpkgs.nixlore.dev>
In-Reply-To: <47850@nixpkgs.nixlore.dev>
References: <47850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47850#issuecomment-426898676
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47850&attempt_id=652e5f5a-f524-4d6c-8871-55cb890b6254)

Attempted: babeld

Partial log (click to expand)
```
cp -f babeld.man /nix/store/a6bwvw69vpi8mzi32sh2lkb04qd9l76j-babeld-1.8.3/share/man/man8/babeld.8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a6bwvw69vpi8mzi32sh2lkb04qd9l76j-babeld-1.8.3
shrinking /nix/store/a6bwvw69vpi8mzi32sh2lkb04qd9l76j-babeld-1.8.3/bin/babeld
gzipping man pages under /nix/store/a6bwvw69vpi8mzi32sh2lkb04qd9l76j-babeld-1.8.3/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a6bwvw69vpi8mzi32sh2lkb04qd9l76j-babeld-1.8.3/bin
patching script interpreter paths in /nix/store/a6bwvw69vpi8mzi32sh2lkb04qd9l76j-babeld-1.8.3
checking for references to /build in /nix/store/a6bwvw69vpi8mzi32sh2lkb04qd9l76j-babeld-1.8.3...
/nix/store/a6bwvw69vpi8mzi32sh2lkb04qd9l76j-babeld-1.8.3
```
