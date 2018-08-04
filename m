From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.9.2 -> 1.9.4
Date: Sat, 04 Aug 2018 22:22:21 +0000
Message-ID: <44477.c410481534@nixpkgs.nixlore.dev>
In-Reply-To: <44477@nixpkgs.nixlore.dev>
References: <44477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44477#issuecomment-410481534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44477&attempt_id=6fe4a0d5-d0f8-4f21-993f-1f668fe85841)

Attempted: yarn, yarn2nix

Partial log (click to expand)
```
installing
Processing  yarn2nix
Linked yarn2nix
post-installation fixup
strip is /nix/store/qfxcr8c4fg7lkybrny9n2sb77bmippdx-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wp6zdb1ljn61r6si34cccspdfg3qaba5-yarn2nix-1.0.0/bin
patching script interpreter paths in /nix/store/wp6zdb1ljn61r6si34cccspdfg3qaba5-yarn2nix-1.0.0
/nix/store/wp6zdb1ljn61r6si34cccspdfg3qaba5-yarn2nix-1.0.0/node_modules/yarn2nix/bin/yarn2nix.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/h243zg79acqqzbpsy7fa42zby75x4l9b-nodejs-8.11.3/bin/node"
/nix/store/zjmid3f6p8l2mx5hjlrwvnrpvbj9y5ym-yarn-1.9.4
/nix/store/wp6zdb1ljn61r6si34cccspdfg3qaba5-yarn2nix-1.0.0
```
