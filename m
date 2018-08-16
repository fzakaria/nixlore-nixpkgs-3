From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.tiddlywiki: init at 5.1.17
Date: Thu, 16 Aug 2018 00:34:58 +0000
Message-ID: <44699.c413383513@nixpkgs.nixlore.dev>
In-Reply-To: <44699@nixpkgs.nixlore.dev>
References: <44699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44699#issuecomment-413383513
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44699&attempt_id=c3372157-33b4-433c-9a60-5fd507db9449)

Attempted: nodePackages.tiddlywiki

Partial log (click to expand)
```
./tiddlywiki/bin/clean.sh: interpreter directive changed from "/bin/bash" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash"
./tiddlywiki/bin/2bld.sh: interpreter directive changed from "/bin/bash" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash"
./tiddlywiki/bin/tankbld.sh: interpreter directive changed from "/bin/bash" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash"
./tiddlywiki/bin/test.sh: interpreter directive changed from "/bin/bash" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash"
./tiddlywiki/bin/serve.sh: interpreter directive changed from "/bin/bash" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash"
./tiddlywiki/tiddlywiki.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/j2l6jyycpd5biclbl68kdqg5d7hlh4qb-nodejs-6.14.3/bin/node"
npm WARN tiddlywiki@5.1.17 license should be a valid SPDX license expression
post-installation fixup
patching script interpreter paths in /nix/store/wwihcv0kmv2cd17qszsi118h0my8wvlk-node-tiddlywiki-5.1.17
/nix/store/wwihcv0kmv2cd17qszsi118h0my8wvlk-node-tiddlywiki-5.1.17
```
