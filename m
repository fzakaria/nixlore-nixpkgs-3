From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoPackage: remove build-time dependency on parallel (and perl)
Date: Tue, 20 Nov 2018 12:50:30 +0000
Message-ID: <50752.c440262222@nixpkgs.nixlore.dev>
In-Reply-To: <50752@nixpkgs.nixlore.dev>
References: <50752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50752#issuecomment-440262222
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50752&attempt_id=16b362bf-2e0f-4b52-a4e6-e0cd8921c45d)

Attempted: direnv

Partial log (click to expand)
```
install direnv /nix/store/685dh7pksrqb6fxpysnlskgf6b5hild3-direnv-2.17.0-bin/bin
cp -R man/*.1 /nix/store/685dh7pksrqb6fxpysnlskgf6b5hild3-direnv-2.17.0-bin/share/man/man1
post-installation fixup
gzipping man pages under /nix/store/685dh7pksrqb6fxpysnlskgf6b5hild3-direnv-2.17.0-bin/share/man/
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/685dh7pksrqb6fxpysnlskgf6b5hild3-direnv-2.17.0-bin/bin
patching script interpreter paths in /nix/store/685dh7pksrqb6fxpysnlskgf6b5hild3-direnv-2.17.0-bin
strip is /nix/store/rk3p99jbj4idl3dkkg1rxja5gz0qgs98-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/55pvr46qy441hql6qzyjm32wj8jjzj0v-direnv-2.17.0
/nix/store/685dh7pksrqb6fxpysnlskgf6b5hild3-direnv-2.17.0-bin
```
