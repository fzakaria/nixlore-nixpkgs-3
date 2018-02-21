From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.cil: fix build on Darwin
Date: Wed, 21 Feb 2018 19:08:53 +0000
Message-ID: <35282.c367435996@nixpkgs.nixlore.dev>
In-Reply-To: <35282@nixpkgs.nixlore.dev>
References: <35282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35282#issuecomment-367435996
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35282&attempt_id=e831c739-ac5f-495b-81d0-84ae1dc89084)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/cil-1.7.3/lib'
/nix/store/v9qcwraxmcv4s5v62slzkbwk9182izs9-coreutils-8.29/bin/install -c -m 0755 bin/cilly.* /nix/store/wz66awjpm842y237l71l3sdicakbzjcs-ocaml-cil-1.7.3/bin
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wz66awjpm842y237l71l3sdicakbzjcs-ocaml-cil-1.7.3
shrinking /nix/store/wz66awjpm842y237l71l3sdicakbzjcs-ocaml-cil-1.7.3/bin/cilly.native
strip is /nix/store/skd6ix5ipkyhxzq7naylj4digawakl4j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wz66awjpm842y237l71l3sdicakbzjcs-ocaml-cil-1.7.3/lib  /nix/store/wz66awjpm842y237l71l3sdicakbzjcs-ocaml-cil-1.7.3/bin
patching script interpreter paths in /nix/store/wz66awjpm842y237l71l3sdicakbzjcs-ocaml-cil-1.7.3
checking for references to /build in /nix/store/wz66awjpm842y237l71l3sdicakbzjcs-ocaml-cil-1.7.3...
/nix/store/wz66awjpm842y237l71l3sdicakbzjcs-ocaml-cil-1.7.3
```
