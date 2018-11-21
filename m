From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Go cross compilation preparation
Date: Wed, 21 Nov 2018 18:31:33 +0000
Message-ID: <50885.c440767586@nixpkgs.nixlore.dev>
In-Reply-To: <50885@nixpkgs.nixlore.dev>
References: <50885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50885#issuecomment-440767586
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50885&attempt_id=b0c09bf1-82b4-45c4-b95d-f899360430eb)

Attempted: direnv

Partial log (click to expand)
```
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/6bbrn6giwqsvv44vkv74l9fjd4416v66-direnv-2.17.0-bin/bin
patching script interpreter paths in /nix/store/6bbrn6giwqsvv44vkv74l9fjd4416v66-direnv-2.17.0-bin
checking for references to /build/ in /nix/store/6bbrn6giwqsvv44vkv74l9fjd4416v66-direnv-2.17.0-bin...
cannot find section .dynamic
shrinking RPATHs of ELF executables and libraries in /nix/store/9z2d9c8d199ksfwsxd01x5ybcl805f7d-direnv-2.17.0
strip is /nix/store/1jprj383qnzd50vn8qq3a0id6a08a9fi-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/9z2d9c8d199ksfwsxd01x5ybcl805f7d-direnv-2.17.0
checking for references to /build/ in /nix/store/9z2d9c8d199ksfwsxd01x5ybcl805f7d-direnv-2.17.0...
/nix/store/6bbrn6giwqsvv44vkv74l9fjd4416v66-direnv-2.17.0-bin
```
