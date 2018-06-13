From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] skim: 0.4.0 -> 0.5.0
Date: Wed, 13 Jun 2018 18:41:08 +0000
Message-ID: <41936.c397043354@nixpkgs.nixlore.dev>
In-Reply-To: <41936@nixpkgs.nixlore.dev>
References: <41936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41936#issuecomment-397043354
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41936&attempt_id=97753c4e-6bda-4a5f-84ab-198fe3fe18fa)

Attempted: skim

Partial log (click to expand)
```
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j95bavdghx536d1hkn4jyd22l71wbgz4-skim-0.5.0/bin
patching script interpreter paths in /nix/store/j95bavdghx536d1hkn4jyd22l71wbgz4-skim-0.5.0
/nix/store/j95bavdghx536d1hkn4jyd22l71wbgz4-skim-0.5.0/bin/sk-tmux: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/j95bavdghx536d1hkn4jyd22l71wbgz4-skim-0.5.0...
shrinking RPATHs of ELF executables and libraries in /nix/store/fjz9ri8a1smlk68qpgs1v7yyclaixdsz-skim-0.5.0-vim
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/fjz9ri8a1smlk68qpgs1v7yyclaixdsz-skim-0.5.0-vim
checking for references to /build in /nix/store/fjz9ri8a1smlk68qpgs1v7yyclaixdsz-skim-0.5.0-vim...
/nix/store/j95bavdghx536d1hkn4jyd22l71wbgz4-skim-0.5.0
```
