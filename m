From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ocamlPackages.{uunf,uucp,uuseg}: 10.0 -> 11.0.0
Date: Mon, 30 Jul 2018 14:34:47 +0000
Message-ID: <44220.c408885349@nixpkgs.nixlore.dev>
In-Reply-To: <44220@nixpkgs.nixlore.dev>
References: <44220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44220#issuecomment-408885349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44220&attempt_id=a82eeb65-21af-49d1-9cf6-f5c7355a01b1)

Attempted: stog, jackline

Partial log (click to expand)
```
  mk-stog mk-stog.byte mk-stog-ocaml-session \
  latex2stog latex2stog.byte \
  /nix/store/5ifj480lbl9ibq8pnjhf5i3xzp10fna6-stog-0.18.0/bin
make[1]: Leaving directory '/private/tmp/nix-build-stog-0.18.0.drv-0/source/src'
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5ifj480lbl9ibq8pnjhf5i3xzp10fna6-stog-0.18.0/lib  /nix/store/5ifj480lbl9ibq8pnjhf5i3xzp10fna6-stog-0.18.0/bin
patching script interpreter paths in /nix/store/5ifj480lbl9ibq8pnjhf5i3xzp10fna6-stog-0.18.0
/nix/store/5ifj480lbl9ibq8pnjhf5i3xzp10fna6-stog-0.18.0
/nix/store/nx3dkb200p3sgv6ib4mv13jac0kk9lgg-jackline-2017-12-24
```
