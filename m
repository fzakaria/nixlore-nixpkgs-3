From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Tue, 20 Nov 2018 13:43:23 +0000
Message-ID: <50835.c440277686@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-440277686
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=b3d00aa5-3732-4e57-bf5d-edeabde8f179)

Attempted: pkgsCross.aarch64-multiplatform.direnv

Partial log (click to expand)
```
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/3xdf3jawkdzidhkl1fblz2qha8wfpqh5-direnv-2.17.0-bin/bin
patching script interpreter paths in /nix/store/3xdf3jawkdzidhkl1fblz2qha8wfpqh5-direnv-2.17.0-bin
checking for references to /build in /nix/store/3xdf3jawkdzidhkl1fblz2qha8wfpqh5-direnv-2.17.0-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/qm6lrk05n45v6gkclj37bx8g51qs66cn-direnv-2.17.0
strip is /nix/store/6dpnd5aniypn8124mmy8f88s4mq2zl07-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qm6lrk05n45v6gkclj37bx8g51qs66cn-direnv-2.17.0
checking for references to /build in /nix/store/qm6lrk05n45v6gkclj37bx8g51qs66cn-direnv-2.17.0...
/nix/store/3xdf3jawkdzidhkl1fblz2qha8wfpqh5-direnv-2.17.0-bin
```
