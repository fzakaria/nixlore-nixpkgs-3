From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages.tiddlywiki: init at 5.1.17
Date: Thu, 16 Aug 2018 00:35:23 +0000
Message-ID: <44699.c413383592@nixpkgs.nixlore.dev>
In-Reply-To: <44699@nixpkgs.nixlore.dev>
References: <44699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44699#issuecomment-413383592
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44699&attempt_id=1d43378b-1804-4fd9-a1e2-5b8e1933037a)

Attempted: nodePackages.tiddlywiki

Partial log (click to expand)
```
./tiddlywiki/bin/ginsu.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
./tiddlywiki/bin/clean.sh: interpreter directive changed from "/bin/bash" to "/nix/store/7q3ayirslrcva28wava6zpjcflcz1h3b-bash-4.4-p23/bin/bash"
./tiddlywiki/tiddlywiki.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/fn158mclqsa936hiyknrip0f881vbpvh-nodejs-6.14.3/bin/node"
npm WARN tiddlywiki@5.1.17 license should be a valid SPDX license expression
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g6dlxy1hsvx5g41g83lqidmmfxcks10s-node-tiddlywiki-5.1.17
patching script interpreter paths in /nix/store/g6dlxy1hsvx5g41g83lqidmmfxcks10s-node-tiddlywiki-5.1.17
head: error writing 'standard output': Broken pipe
checking for references to /build in /nix/store/g6dlxy1hsvx5g41g83lqidmmfxcks10s-node-tiddlywiki-5.1.17...
/nix/store/g6dlxy1hsvx5g41g83lqidmmfxcks10s-node-tiddlywiki-5.1.17
```
