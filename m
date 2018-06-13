From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.7.0 -> 1.8.0
Date: Wed, 13 Jun 2018 11:06:11 +0000
Message-ID: <41895.c396899888@nixpkgs.nixlore.dev>
In-Reply-To: <41895@nixpkgs.nixlore.dev>
References: <41895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41895#issuecomment-396899888
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41895&attempt_id=2126a972-efca-4382-9302-182f852fdf78)

Attempted: yarn, yarn2nix

Partial log (click to expand)
```
Linked yarn2nix
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sdwyfrc9a91fh94h64cg3xgchc4dw4bv-yarn2nix-1.0.0
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sdwyfrc9a91fh94h64cg3xgchc4dw4bv-yarn2nix-1.0.0/bin
patching script interpreter paths in /nix/store/sdwyfrc9a91fh94h64cg3xgchc4dw4bv-yarn2nix-1.0.0
/nix/store/sdwyfrc9a91fh94h64cg3xgchc4dw4bv-yarn2nix-1.0.0/node_modules/yarn2nix/bin/yarn2nix.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/138777ah3x4h0bvnr0wjkgmi1x8hzidr-nodejs-8.11.2/bin/node"
checking for references to /build in /nix/store/sdwyfrc9a91fh94h64cg3xgchc4dw4bv-yarn2nix-1.0.0...
/nix/store/slbvxwcwrfvxgch9mzg7131fs866b3av-yarn-1.8.0
/nix/store/sdwyfrc9a91fh94h64cg3xgchc4dw4bv-yarn2nix-1.0.0
```
