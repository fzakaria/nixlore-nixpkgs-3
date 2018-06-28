From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.utop: 1.19.3 -> 2.1.0
Date: Thu, 28 Jun 2018 20:57:10 +0000
Message-ID: <42734.c401170908@nixpkgs.nixlore.dev>
In-Reply-To: <42734@nixpkgs.nixlore.dev>
References: <42734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42734#issuecomment-401170908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42734&attempt_id=7f205be2-f08f-48fa-b3cf-eb6540fa54bd)

Attempted: ocamlPackages.utop

Partial log (click to expand)
```
post-installation fixup
moving /nix/store/r3v8hdaixwfv5pjjahvgsdpgkg70kbbj-utop-2.1.0/man to /nix/store/r3v8hdaixwfv5pjjahvgsdpgkg70kbbj-utop-2.1.0/share/man
moving /nix/store/r3v8hdaixwfv5pjjahvgsdpgkg70kbbj-utop-2.1.0/doc to /nix/store/r3v8hdaixwfv5pjjahvgsdpgkg70kbbj-utop-2.1.0/share/doc
shrinking RPATHs of ELF executables and libraries in /nix/store/r3v8hdaixwfv5pjjahvgsdpgkg70kbbj-utop-2.1.0
gzipping man pages under /nix/store/r3v8hdaixwfv5pjjahvgsdpgkg70kbbj-utop-2.1.0/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/r3v8hdaixwfv5pjjahvgsdpgkg70kbbj-utop-2.1.0/lib  /nix/store/r3v8hdaixwfv5pjjahvgsdpgkg70kbbj-utop-2.1.0/bin
patching script interpreter paths in /nix/store/r3v8hdaixwfv5pjjahvgsdpgkg70kbbj-utop-2.1.0
checking for references to /build in /nix/store/r3v8hdaixwfv5pjjahvgsdpgkg70kbbj-utop-2.1.0...
/nix/store/r3v8hdaixwfv5pjjahvgsdpgkg70kbbj-utop-2.1.0
```
