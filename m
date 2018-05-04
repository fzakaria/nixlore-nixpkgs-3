From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: add yarnpkg binary to outputs and use nodejs dependency
Date: Fri, 04 May 2018 13:46:00 +0000
Message-ID: <35063.c386606175@nixpkgs.nixlore.dev>
In-Reply-To: <35063@nixpkgs.nixlore.dev>
References: <35063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35063#issuecomment-386606175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35063&attempt_id=b9cceb57-d499-4065-806f-5fa5e5767b78)

Attempted: nodePackages.yarn

Partial log (click to expand)
```
patching script interpreter paths in .
./yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/rlijl90m74dzd0irc938wrzw9mspmxyd-nodejs-6.14.1/bin/node"
./yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/rlijl90m74dzd0irc938wrzw9mspmxyd-nodejs-6.14.1/bin/node"
./yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/a4qslf0yfs44mhnbagarn232sjnckhy0-bash-4.4-p19/bin/sh"
./yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/rlijl90m74dzd0irc938wrzw9mspmxyd-nodejs-6.14.1/bin/node"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hisb09fy9g52m9ajk96aq6bzcgqnz0xp-node-yarn-1.6.0
patching script interpreter paths in /nix/store/hisb09fy9g52m9ajk96aq6bzcgqnz0xp-node-yarn-1.6.0
checking for references to /build in /nix/store/hisb09fy9g52m9ajk96aq6bzcgqnz0xp-node-yarn-1.6.0...
/nix/store/hisb09fy9g52m9ajk96aq6bzcgqnz0xp-node-yarn-1.6.0
```
