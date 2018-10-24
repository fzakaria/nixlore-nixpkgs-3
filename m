From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: init at 11.5.0
Date: Wed, 24 Oct 2018 13:06:10 +0000
Message-ID: <48911.c432647595@nixpkgs.nixlore.dev>
In-Reply-To: <48911@nixpkgs.nixlore.dev>
References: <48911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48911#issuecomment-432647595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48911&attempt_id=fbcf6eda-b65a-4eb8-bc6e-f27dd88d6f0b)

Attempted: nodejs-11_x

Partial log (click to expand)
```
installing /nix/store/xzv8mkyw5bnqfb2gxwsr7kqmzlzcksyg-nodejs-11.0.0/lib/node_modules/npm/node_modules/nopt/bin/nopt.js
installing /nix/store/xzv8mkyw5bnqfb2gxwsr7kqmzlzcksyg-nodejs-11.0.0/lib/node_modules/npm/node_modules/node-gyp/README.md
installing /nix/store/xzv8mkyw5bnqfb2gxwsr7kqmzlzcksyg-nodejs-11.0.0/lib/node_modules/npm/node_modules/node-gyp/package.json
installing /nix/store/xzv8mkyw5bnqfb2gxwsr7kqmzlzcksyg-nodejs-11.0.0/lib/node_modules/npm/node_modules/node-gyp/LICENSE
installing /nix/store/xzv8mkyw5bnqfb2gxwsr7kqmzlzcksyg-nodejs-11.0.0/lib/node_modules/npm/node_modules/node-gyp/CONTRIBUTING.md
installing /nix/store/xzv8mkyw5bnqfb2gxwsr7kqmzlzcksyg-nodejs-11.0.0/lib/node_modules/npm/node_modules/node-gyp/CHANGELOG.md
installing /nix/store/xzv8mkyw5bnqfb2gxwsr7kqmzlzcksyg-nodejs-11.0.0/lib/node_modules/npm/node_modules/node-gyp/addon.gypi
installing /nix/store/xzv8mk
builder for '/nix/store/13ch5i0by1p758n8dl7vsmv7xrnwdhjf-nodejs-11.0.0.drv' failed with exit code 2
error: build of '/nix/store/13ch5i0by1p758n8dl7vsmv7xrnwdhjf-nodejs-11.0.0.drv' failed
```
