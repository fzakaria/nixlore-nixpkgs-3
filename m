From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: 10.11.0 -> 10.12.0
Date: Thu, 11 Oct 2018 09:29:40 +0000
Message-ID: <48186.c428886892@nixpkgs.nixlore.dev>
In-Reply-To: <48186@nixpkgs.nixlore.dev>
References: <48186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48186#issuecomment-428886892
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48186&attempt_id=a0337cff-c6be-4d43-bf84-0e78a81dea14)

Attempted: nodejs-10_x

Partial log (click to expand)
```
installing /nix/store/6dyf3i323zyfsajxbnh63pqnzpdh2m6y-nodejs-10.12.0/lib/node_modules/npm/node_modules/npm-install-checks/LICENSE
installing /nix/store/6dyf3i323zyfsajxbnh63pqnzpdh2m6y-nodejs-10.12.0/lib/node_modules/npm/node_modules/npm-install-checks/index.js
installing /nix/store/6dyf3i323zyfsajxbnh63pqnzpdh2m6y-nodejs-10.12.0/lib/node_modules/npm/node_modules/npm-install-checks/CHANGELOG.md
installing /nix/store/6dyf3i323zyfsajxbnh63pqnzpdh2m6y-nodejs-10.12.0/lib/node_modules/npm/node_modules/npm-cache-filename/test.js
installing /nix/store/6dyf3i323zyfsajxbnh63pqnzpdh2m6y-nodejs-10.12.0/lib/node_modules/npm/node_modules/npm-cache-filename/README.md
installing /nix/store/6dyf3i323zyfsajxbnh63pqnzpdh2m6y-nodejs-10.12.0/lib/node_modules/npm/node_modules/npm-cache-filename/package.json
installing /nix/store/6dyf3i323zyfsajxbnh63pqnzpdh2m6y-nodejs-10.12.0/lib/node_modules/npm/node_modules/npm-cache-filename/LICENSE
installing /nix/store/6dyf3i323zyfsajxbnh63pqnzpdh2m6y-nodejs-10.12.0/lib/node_modules/npm/node_modules/npm-ca
builder for '/nix/store/wh648i2l8kyml8qrnhd7kx4f758ipgpd-nodejs-10.12.0.drv' failed with exit code 2
error: build of '/nix/store/wh648i2l8kyml8qrnhd7kx4f758ipgpd-nodejs-10.12.0.drv' failed
```
