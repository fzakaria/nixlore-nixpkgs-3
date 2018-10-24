From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: init at 11.5.0
Date: Wed, 24 Oct 2018 13:14:20 +0000
Message-ID: <48911.c432650898@nixpkgs.nixlore.dev>
In-Reply-To: <48911@nixpkgs.nixlore.dev>
References: <48911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48911#issuecomment-432650898
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48911&attempt_id=ff9bd6cc-973b-4851-972e-46c0e67b3a74)

Attempted: nodejs-11_x

Partial log (click to expand)
```
installing /nix/store/0nsb1clih5k3d07xsb8sr4c315sybcnj-nodejs-11.0.0/lib/node_modules/npm/node_modules/lockfile/lockfile.js
installing /nix/store/0nsb1clih5k3d07xsb8sr4c315sybcnj-nodejs-11.0.0/lib/node_modules/npm/node_modules/lockfile/CHANGELOG.md
installing /nix/store/0nsb1clih5k3d07xsb8sr4c315sybcnj-nodejs-11.0.0/lib/node_modules/npm/node_modules/lockfile/.travis.yml
installing /nix/store/0nsb1clih5k3d07xsb8sr4c315sybcnj-nodejs-11.0.0/lib/node_modules/npm/node_modules/lockfile/README.md
installing /nix/store/0nsb1clih5k3d07xsb8sr4c315sybcnj-nodejs-11.0.0/lib/node_modules/npm/node_modules/lockfile/gen-changelog.sh
installing /nix/store/0nsb1clih5k3d07xsb8sr4c315sybcnj-nodejs-11.0.0/lib/node_modules/npm/node_modules/rimraf/bin.js
installing /nix/store/0nsb1clih5k3d07xsb8sr4c315sybcnj-nodejs-11.0.0/lib/node_modules/npm/node_modules/rimraf/LICENSE
installing /nix/store/0nsb1clih5k3d07xsb8sr4c315sybcnj-nodejs-
builder for '/nix/store/k1ww35ij6c9r0vxxrqpmid1lpmhpq3zm-nodejs-11.0.0.drv' failed with exit code 2
error: build of '/nix/store/k1ww35ij6c9r0vxxrqpmid1lpmhpq3zm-nodejs-11.0.0.drv' failed
```
