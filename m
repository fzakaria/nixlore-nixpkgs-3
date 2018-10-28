From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: re-enable GOCACHE
Date: Sun, 28 Oct 2018 14:16:20 +0000
Message-ID: <49346.c433709311@nixpkgs.nixlore.dev>
In-Reply-To: <49346@nixpkgs.nixlore.dev>
References: <49346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49346#issuecomment-433709311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49346&attempt_id=763734e5-0929-4f74-89f7-03f4bf122ace)

Attempted: direnv

Partial log (click to expand)
```
install direnv /nix/store/9riz9jf33pgnxnpy0zh2qxf1clszx1yw-direnv-2.17.0-bin/bin
cp -R man/*.1 /nix/store/9riz9jf33pgnxnpy0zh2qxf1clszx1yw-direnv-2.17.0-bin/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/9riz9jf33pgnxnpy0zh2qxf1clszx1yw-direnv-2.17.0-bin/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/9riz9jf33pgnxnpy0zh2qxf1clszx1yw-direnv-2.17.0-bin/bin
patching script interpreter paths in /nix/store/9riz9jf33pgnxnpy0zh2qxf1clszx1yw-direnv-2.17.0-bin
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/vz112dchzdwdbcpzbajvzmz2d9vhxh45-direnv-2.17.0
/nix/store/9riz9jf33pgnxnpy0zh2qxf1clszx1yw-direnv-2.17.0-bin
```
