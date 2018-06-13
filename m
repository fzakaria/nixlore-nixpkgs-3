From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.7.0 -> 1.8.0
Date: Wed, 13 Jun 2018 11:06:28 +0000
Message-ID: <41895.c396899949@nixpkgs.nixlore.dev>
In-Reply-To: <41895@nixpkgs.nixlore.dev>
References: <41895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41895#issuecomment-396899949
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41895&attempt_id=48baba30-6dec-4504-978d-ce5fdd61c417)

Attempted: yarn, yarn2nix

Partial log (click to expand)
```
installing
Processing  yarn2nix
Linked yarn2nix
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/wfr006cgslviy462v2xd5l3zl8m65qzj-yarn2nix-1.0.0/bin
patching script interpreter paths in /nix/store/wfr006cgslviy462v2xd5l3zl8m65qzj-yarn2nix-1.0.0
/nix/store/wfr006cgslviy462v2xd5l3zl8m65qzj-yarn2nix-1.0.0/node_modules/yarn2nix/bin/yarn2nix.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/24mslvs65h5gxv4lkmsscvpng2y630ak-nodejs-8.11.2/bin/node"
/nix/store/8h50ncjmpkwillz37pqbm256wisrjgr0-yarn-1.8.0
/nix/store/wfr006cgslviy462v2xd5l3zl8m65qzj-yarn2nix-1.0.0
```
