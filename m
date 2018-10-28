From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.menhir: 20170712 -> 20181026
Date: Sun, 28 Oct 2018 20:57:24 +0000
Message-ID: <49349.c433740767@nixpkgs.nixlore.dev>
In-Reply-To: <49349@nixpkgs.nixlore.dev>
References: <49349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49349#issuecomment-433740767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49349&attempt_id=cff88ccb-9af1-44cb-b928-71ed999bfa97)

Attempted: ocamlPackages.menhir

Partial log (click to expand)
```
  cp -r doc/manual.pdf doc/manual.html doc/manual*.png demos /nix/store/4766a2g598hs3l0ljfgbdfpk6bh7w5pq-menhir-20181026/share/doc/menhir ; \
  cp -r doc/menhir.1 /nix/store/4766a2g598hs3l0ljfgbdfpk6bh7w5pq-menhir-20181026/share/man/man1 ; \
fi
post-installation fixup
gzipping man pages under /nix/store/4766a2g598hs3l0ljfgbdfpk6bh7w5pq-menhir-20181026/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/4766a2g598hs3l0ljfgbdfpk6bh7w5pq-menhir-20181026/lib  /nix/store/4766a2g598hs3l0ljfgbdfpk6bh7w5pq-menhir-20181026/bin
patching script interpreter paths in /nix/store/4766a2g598hs3l0ljfgbdfpk6bh7w5pq-menhir-20181026
/nix/store/4766a2g598hs3l0ljfgbdfpk6bh7w5pq-menhir-20181026/share/doc/menhir/demos/obsolete/ocamldep.wrapper: interpreter directive changed from "/usr/bin/env ocaml" to "/nix/store/bnnim7p5y62yfmbqna7hh0x3prl38x51-ocaml-4.06.1/bin/ocaml"
/nix/store/4766a2g598hs3l0ljfgbdfpk6bh7w5pq-menhir-20181026
```
