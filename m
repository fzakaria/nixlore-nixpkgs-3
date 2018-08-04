From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.9.2 -> 1.9.4
Date: Sat, 04 Aug 2018 22:22:36 +0000
Message-ID: <44477.c410481549@nixpkgs.nixlore.dev>
In-Reply-To: <44477@nixpkgs.nixlore.dev>
References: <44477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44477#issuecomment-410481549
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44477&attempt_id=24508ed5-dd5c-46d2-99e1-ce05b1453c12)

Attempted: yarn, yarn2nix

Partial log (click to expand)
```
Linked yarn2nix
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ckvqmqkasmxp3bnzfwzndl26bksmz13z-yarn2nix-1.0.0
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ckvqmqkasmxp3bnzfwzndl26bksmz13z-yarn2nix-1.0.0/bin
patching script interpreter paths in /nix/store/ckvqmqkasmxp3bnzfwzndl26bksmz13z-yarn2nix-1.0.0
/nix/store/ckvqmqkasmxp3bnzfwzndl26bksmz13z-yarn2nix-1.0.0/node_modules/yarn2nix/bin/yarn2nix.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/mq94qwi3si7x5ii3z7p5isrf0lfwsgqs-nodejs-8.11.3/bin/node"
checking for references to /build in /nix/store/ckvqmqkasmxp3bnzfwzndl26bksmz13z-yarn2nix-1.0.0...
/nix/store/khcxzskn136qiz79l0rbj8pz1czvfdzx-yarn-1.9.4
/nix/store/ckvqmqkasmxp3bnzfwzndl26bksmz13z-yarn2nix-1.0.0
```
