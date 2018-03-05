From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] yarn2nix: Init at 0.1.0
Date: Mon, 05 Mar 2018 18:51:20 +0000
Message-ID: <35340.c370522921@nixpkgs.nixlore.dev>
In-Reply-To: <35340@nixpkgs.nixlore.dev>
References: <35340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35340#issuecomment-370522921
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35340&attempt_id=ebefbecf-1ae4-4980-9e3f-a1c1f6271ce7)

Partial log (click to expand)
```
installing
Processing  yarn2nix
Linked yarn2nix
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g2a74ljvrhvi3bar8narcn25lxxg99b5-yarn2nix-1.0.0
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g2a74ljvrhvi3bar8narcn25lxxg99b5-yarn2nix-1.0.0/bin 
patching script interpreter paths in /nix/store/g2a74ljvrhvi3bar8narcn25lxxg99b5-yarn2nix-1.0.0
/nix/store/g2a74ljvrhvi3bar8narcn25lxxg99b5-yarn2nix-1.0.0/node_modules/yarn2nix/bin/yarn2nix.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/bnrrcf3204356l91iy7aijz3cw58l9g0-nodejs-6.13.0/bin/node"
checking for references to /tmp/nix-build-yarn2nix-1.0.0.drv-0 in /nix/store/g2a74ljvrhvi3bar8narcn25lxxg99b5-yarn2nix-1.0.0...
```
