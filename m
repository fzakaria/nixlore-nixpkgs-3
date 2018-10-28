From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.menhir: 20170712 -> 20181026
Date: Sun, 28 Oct 2018 21:04:43 +0000
Message-ID: <49349.c433741297@nixpkgs.nixlore.dev>
In-Reply-To: <49349@nixpkgs.nixlore.dev>
References: <49349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49349#issuecomment-433741297
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49349&attempt_id=a40425c5-1297-4819-8382-1a2f5f5b6c3e)

Attempted: ocamlPackages.menhir

Partial log (click to expand)
```
shrinking /nix/store/i8579sql9p8icbl41whwfmg50qbipdp5-menhir-20181026/bin/menhir
gzipping man pages under /nix/store/i8579sql9p8icbl41whwfmg50qbipdp5-menhir-20181026/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/i8579sql9p8icbl41whwfmg50qbipdp5-menhir-20181026/lib  /nix/store/i8579sql9p8icbl41whwfmg50qbipdp5-menhir-20181026/bin
patching script interpreter paths in /nix/store/i8579sql9p8icbl41whwfmg50qbipdp5-menhir-20181026
/nix/store/i8579sql9p8icbl41whwfmg50qbipdp5-menhir-20181026/share/doc/menhir/demos/obsolete/ocamldep.wrapper: interpreter directive changed from "/usr/bin/env ocaml" to "/nix/store/hwf2kgm1ad03dibzxc7ym5dvfjysvp7h-ocaml-4.06.1/bin/ocaml"
checking for references to /build in /nix/store/i8579sql9p8icbl41whwfmg50qbipdp5-menhir-20181026...
wrong ELF type
wrong ELF type
/nix/store/i8579sql9p8icbl41whwfmg50qbipdp5-menhir-20181026
```
