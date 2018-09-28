From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.9.4 -> 1.10.1
Date: Fri, 28 Sep 2018 18:28:33 +0000
Message-ID: <47405.c425526152@nixpkgs.nixlore.dev>
In-Reply-To: <47405@nixpkgs.nixlore.dev>
References: <47405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47405#issuecomment-425526152
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47405&attempt_id=b82dd6cb-8a8c-4570-8fe9-452b4b12c9fc)

Attempted: yarn2nix

Partial log (click to expand)
```
no Makefile, doing nothing
installing
Processing  yarn2nix
Linked yarn2nix
post-installation fixup
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ggc28gki3j3s55p14pxkyqknh9iyb46v-yarn2nix-1.0.0/bin
patching script interpreter paths in /nix/store/ggc28gki3j3s55p14pxkyqknh9iyb46v-yarn2nix-1.0.0
/nix/store/ggc28gki3j3s55p14pxkyqknh9iyb46v-yarn2nix-1.0.0/node_modules/yarn2nix/bin/yarn2nix.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/8aj1nn7xczmpd5n2jckcsbxh1vmxkidn-nodejs-8.11.4/bin/node"
/nix/store/ggc28gki3j3s55p14pxkyqknh9iyb46v-yarn2nix-1.0.0
```
