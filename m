From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 16:20:15 +0000
Message-ID: <50835.c440333330@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440333330
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=fc8fea33-9043-4244-9bdc-96b6185b5564)

Attempted: direnv

Partial log (click to expand)
```
install direnv /nix/store/nazwiifplsfk4jcl4yscw6izppzb902g-direnv-2.17.0-bin/bin
cp -R man/*.1 /nix/store/nazwiifplsfk4jcl4yscw6izppzb902g-direnv-2.17.0-bin/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/nazwiifplsfk4jcl4yscw6izppzb902g-direnv-2.17.0-bin/share/man/
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nazwiifplsfk4jcl4yscw6izppzb902g-direnv-2.17.0-bin/bin
patching script interpreter paths in /nix/store/nazwiifplsfk4jcl4yscw6izppzb902g-direnv-2.17.0-bin
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/z0xhjx8nnnxhhf8y5d7zyphyh963k2k2-direnv-2.17.0
/nix/store/nazwiifplsfk4jcl4yscw6izppzb902g-direnv-2.17.0-bin
```
