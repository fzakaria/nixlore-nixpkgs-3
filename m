From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pet: init at 0.3.2
Date: Tue, 24 Jul 2018 14:46:57 +0000
Message-ID: <44033.c407433556@nixpkgs.nixlore.dev>
In-Reply-To: <44033@nixpkgs.nixlore.dev>
References: <44033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44033#issuecomment-407433556
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44033&attempt_id=d15717eb-8876-4508-98d4-14651c9e7a46)

Attempted: pet

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pxcsbixmhjph56dvyx6nw8awmy3g4ffn-pet-0.3.2-bin
shrinking /nix/store/pxcsbixmhjph56dvyx6nw8awmy3g4ffn-pet-0.3.2-bin/bin/pet
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pxcsbixmhjph56dvyx6nw8awmy3g4ffn-pet-0.3.2-bin/bin
patching script interpreter paths in /nix/store/pxcsbixmhjph56dvyx6nw8awmy3g4ffn-pet-0.3.2-bin
checking for references to /build in /nix/store/pxcsbixmhjph56dvyx6nw8awmy3g4ffn-pet-0.3.2-bin...
strip is /nix/store/a245zacjzf3qw0davhvlfarihcy2yyrc-binutils-2.30/bin/strip
/nix/store/pxcsbixmhjph56dvyx6nw8awmy3g4ffn-pet-0.3.2-bin
```
