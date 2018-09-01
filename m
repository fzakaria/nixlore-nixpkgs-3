From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: ensure directories of linkFarm links exist
Date: Sat, 01 Sep 2018 12:42:48 +0000
Message-ID: <45628.c417857130@nixpkgs.nixlore.dev>
In-Reply-To: <45628@nixpkgs.nixlore.dev>
References: <45628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45628#issuecomment-417857130
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45628&attempt_id=3d013c80-c309-4cb2-a1dd-664510154fb0)

Attempted: yarn2nix

The following builds were skipped because they don't evaluate on aarch64-linux: python27Packages.pytorchWithCuda, python36Packages.pytorchWithCuda

Partial log (click to expand)
```
Processing  yarn2nix
Linked yarn2nix
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jvrbw44gwyn39gs5cqnsklj4m3vzcyf0-yarn2nix-1.0.0
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jvrbw44gwyn39gs5cqnsklj4m3vzcyf0-yarn2nix-1.0.0/bin
patching script interpreter paths in /nix/store/jvrbw44gwyn39gs5cqnsklj4m3vzcyf0-yarn2nix-1.0.0
/nix/store/jvrbw44gwyn39gs5cqnsklj4m3vzcyf0-yarn2nix-1.0.0/node_modules/yarn2nix/bin/yarn2nix.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/050f4m5bpdr5mskg8132d7bbxzr4hy0x-nodejs-8.11.4/bin/node"
checking for references to /build in /nix/store/jvrbw44gwyn39gs5cqnsklj4m3vzcyf0-yarn2nix-1.0.0...
/nix/store/jvrbw44gwyn39gs5cqnsklj4m3vzcyf0-yarn2nix-1.0.0
```
