From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: 1.9.4 -> 1.10.1
Date: Thu, 27 Sep 2018 17:53:12 +0000
Message-ID: <47405.c425184936@nixpkgs.nixlore.dev>
In-Reply-To: <47405@nixpkgs.nixlore.dev>
References: <47405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47405#issuecomment-425184936
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47405&attempt_id=cb1ee621-1a51-4e86-baa8-281203e82b0f)

Attempted: yarn

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/af0qf5xzyz2c1rg69rahsp1drdl1q5g1-yarn-1.10.1/libexec  /nix/store/af0qf5xzyz2c1rg69rahsp1drdl1q5g1-yarn-1.10.1/bin
patching script interpreter paths in /nix/store/af0qf5xzyz2c1rg69rahsp1drdl1q5g1-yarn-1.10.1
/nix/store/af0qf5xzyz2c1rg69rahsp1drdl1q5g1-yarn-1.10.1/libexec/yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/8aj1nn7xczmpd5n2jckcsbxh1vmxkidn-nodejs-8.11.4/bin/node"
/nix/store/af0qf5xzyz2c1rg69rahsp1drdl1q5g1-yarn-1.10.1/libexec/yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/sh"
/nix/store/af0qf5xzyz2c1rg69rahsp1drdl1q5g1-yarn-1.10.1/libexec/yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/8aj1nn7xczmpd5n2jckcsbxh1vmxkidn-nodejs-8.11.4/bin/node"
/nix/store/af0qf5xzyz2c1rg69rahsp1drdl1q5g1-yarn-1.10.1/libexec/yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/8aj1nn7xczmpd5n2jckcsbxh1vmxkidn-nodejs-8.11.4/bin/node"
/nix/store/af0qf5xzyz2c1rg69rahsp1drdl1q5g1-yarn-1.10.1
```
