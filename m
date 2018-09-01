From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: ensure directories of linkFarm links exist
Date: Sat, 01 Sep 2018 12:43:56 +0000
Message-ID: <45628.c417857200@nixpkgs.nixlore.dev>
In-Reply-To: <45628@nixpkgs.nixlore.dev>
References: <45628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45628#issuecomment-417857200
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45628&attempt_id=82254693-4e62-457b-9ebc-b07cf742918c)

Attempted: yarn2nix

The following builds were skipped because they don't evaluate on x86_64-darwin: python27Packages.pytorchWithCuda, python36Packages.pytorchWithCuda

Partial log (click to expand)
```
no Makefile, doing nothing
installing
Processing  yarn2nix
Linked yarn2nix
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/x01hmskvk18101mh3rzjk58zjvp4gxr1-yarn2nix-1.0.0/bin
patching script interpreter paths in /nix/store/x01hmskvk18101mh3rzjk58zjvp4gxr1-yarn2nix-1.0.0
/nix/store/x01hmskvk18101mh3rzjk58zjvp4gxr1-yarn2nix-1.0.0/node_modules/yarn2nix/bin/yarn2nix.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/39461zkm26fm6j0iab4agaxahi502sy4-nodejs-8.11.4/bin/node"
/nix/store/x01hmskvk18101mh3rzjk58zjvp4gxr1-yarn2nix-1.0.0
```
