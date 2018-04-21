From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.findlib: 1.7.3 -> 1.8.0
Date: Sat, 21 Apr 2018 11:13:07 +0000
Message-ID: <39223.c383285883@nixpkgs.nixlore.dev>
In-Reply-To: <39223@nixpkgs.nixlore.dev>
References: <39223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39223#issuecomment-383285883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39223&attempt_id=2db7f55c-5c42-40f6-bcb7-7171e4ca3916)

Attempted: ocamlPackages.findlib

Partial log (click to expand)
```
mkdir -p "/nix/store/710fk2fv29hzrb7mhjgxwja9xb5y7bgj-ocaml-findlib-1.8.0/share/man/man1" "/nix/store/710fk2fv29hzrb7mhjgxwja9xb5y7bgj-ocaml-findlib-1.8.0/share/man/man3" "/nix/store/710fk2fv29hzrb7mhjgxwja9xb5y7bgj-ocaml-findlib-1.8.0/share/man/man5"
cp doc/ref-man/ocamlfind.1 "/nix/store/710fk2fv29hzrb7mhjgxwja9xb5y7bgj-ocaml-findlib-1.8.0/share/man/man1"
cp doc/ref-man/META.5 doc/ref-man/site-lib.5 doc/ref-man/findlib.conf.5 "/nix/store/710fk2fv29hzrb7mhjgxwja9xb5y7bgj-ocaml-findlib-1.8.0/share/man/man5"
make[1]: Leaving directory '/private/tmp/nix-build-ocaml-findlib-1.8.0.drv-0/findlib-1.8.0'
post-installation fixup
gzipping man pages under /nix/store/710fk2fv29hzrb7mhjgxwja9xb5y7bgj-ocaml-findlib-1.8.0/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/710fk2fv29hzrb7mhjgxwja9xb5y7bgj-ocaml-findlib-1.8.0/lib  /nix/store/710fk2fv29hzrb7mhjgxwja9xb5y7bgj-ocaml-findlib-1.8.0/bin
patching script interpreter paths in /nix/store/710fk2fv29hzrb7mhjgxwja9xb5y7bgj-ocaml-findlib-1.8.0
/nix/store/710fk2fv29hzrb7mhjgxwja9xb5y7bgj-ocaml-findlib-1.8.0
```
