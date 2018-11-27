From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dolphin: enable wayland
Date: Tue, 27 Nov 2018 10:44:28 +0000
Message-ID: <51098.c442012669@nixpkgs.nixlore.dev>
In-Reply-To: <51098@nixpkgs.nixlore.dev>
References: <51098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51098#issuecomment-442012669
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51098&attempt_id=4a94bda5-953c-435d-b12e-b76e52854ae5)

Attempted: dolphin

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/s3h3cwkghlsf117nbvnnxrc1y6p4bh2p-dolphin-18.08.1/lib  /nix/store/s3h3cwkghlsf117nbvnnxrc1y6p4bh2p-dolphin-18.08.1/bin
patching script interpreter paths in /nix/store/s3h3cwkghlsf117nbvnnxrc1y6p4bh2p-dolphin-18.08.1
checking for references to /build in /nix/store/s3h3cwkghlsf117nbvnnxrc1y6p4bh2p-dolphin-18.08.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/bsbdbbnjp2ldng24g1d32zkypzc955gd-dolphin-18.08.1-dev
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bsbdbbnjp2ldng24g1d32zkypzc955gd-dolphin-18.08.1-dev/lib
patching script interpreter paths in /nix/store/bsbdbbnjp2ldng24g1d32zkypzc955gd-dolphin-18.08.1-dev
checking for references to /build in /nix/store/bsbdbbnjp2ldng24g1d32zkypzc955gd-dolphin-18.08.1-dev...
postPatchMkspecs
postPatchMkspecs
```
