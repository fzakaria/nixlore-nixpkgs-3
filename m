From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yarn: add yarnpkg binary to outputs and use nodejs dependency
Date: Sat, 17 Feb 2018 06:33:40 +0000
Message-ID: <35063.c366421276@nixpkgs.nixlore.dev>
In-Reply-To: <35063@nixpkgs.nixlore.dev>
References: <35063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35063#issuecomment-366421276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35063&attempt_id=20f54490-fc9f-4505-aace-f6dfca47cbff)

Partial log (click to expand)
```
patching script interpreter paths in .
./yarn/lib/cli.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/g2pg448750pf27js1p5niwv831j973wv-nodejs-6.12.3/bin/node"
./yarn/bin/yarn: interpreter directive changed from "/bin/sh" to "/nix/store/shjmvsnwrlg7rd8m0kzgpygqq4if312z-bash-4.4-p12/bin/sh"
./yarn/bin/yarnpkg: interpreter directive changed from "/usr/bin/env node" to "/nix/store/g2pg448750pf27js1p5niwv831j973wv-nodejs-6.12.3/bin/node"
./yarn/bin/yarn.js: interpreter directive changed from "/usr/bin/env node" to "/nix/store/g2pg448750pf27js1p5niwv831j973wv-nodejs-6.12.3/bin/node"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k2n0xn43cn3m8sm7sj80xr1n5raf3fg7-node-yarn-1.3.2
patching script interpreter paths in /nix/store/k2n0xn43cn3m8sm7sj80xr1n5raf3fg7-node-yarn-1.3.2
checking for references to /build in /nix/store/k2n0xn43cn3m8sm7sj80xr1n5raf3fg7-node-yarn-1.3.2...
/nix/store/k2n0xn43cn3m8sm7sj80xr1n5raf3fg7-node-yarn-1.3.2
```
