From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] quassel: 0.12.4 fix RCE & DOS
Date: Sat, 28 Apr 2018 10:01:07 +0000
Message-ID: <39645.c385161908@nixpkgs.nixlore.dev>
In-Reply-To: <39645@nixpkgs.nixlore.dev>
References: <39645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39645#issuecomment-385161908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39645&attempt_id=6c66c141-0695-4b3c-9bbf-f6235afb45fb)

Attempted: quassel

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mw9mc1sl33ryjn9dhlfs7q72fvk1anjx-quassel-kf5-0.12.4
shrinking /nix/store/mw9mc1sl33ryjn9dhlfs7q72fvk1anjx-quassel-kf5-0.12.4/bin/.quassel-wrapped
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mw9mc1sl33ryjn9dhlfs7q72fvk1anjx-quassel-kf5-0.12.4/bin
patching script interpreter paths in /nix/store/mw9mc1sl33ryjn9dhlfs7q72fvk1anjx-quassel-kf5-0.12.4
/nix/store/mw9mc1sl33ryjn9dhlfs7q72fvk1anjx-quassel-kf5-0.12.4/share/quassel/scripts/inxi: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/mw9mc1sl33ryjn9dhlfs7q72fvk1anjx-quassel-kf5-0.12.4...
postPatchMkspecs
/nix/store/mw9mc1sl33ryjn9dhlfs7q72fvk1anjx-quassel-kf5-0.12.4
```
