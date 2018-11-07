From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update nodejs-10_x to 10.13.0
Date: Wed, 07 Nov 2018 11:00:55 +0000
Message-ID: <49453.c436586956@nixpkgs.nixlore.dev>
In-Reply-To: <49453@nixpkgs.nixlore.dev>
References: <49453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49453#issuecomment-436586956
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49453&attempt_id=d326d8c8-2a9c-4198-8c10-2a54daeb25de)

Attempted: nodejs-10_x

Partial log (click to expand)
```
installing /nix/store/679yygasyzw5lz1w4s2a4j8ij94s5mb0-nodejs-10.13.0/lib/node_modules/npm/node_modules/npm-install-checks/LICENSE
installing /nix/store/679yygasyzw5lz1w4s2a4j8ij94s5mb0-nodejs-10.13.0/lib/node_modules/npm/node_modules/npm-install-checks/index.js
installing /nix/store/679yygasyzw5lz1w4s2a4j8ij94s5mb0-nodejs-10.13.0/lib/node_modules/npm/node_modules/npm-install-checks/CHANGELOG.md
installing /nix/store/679yygasyzw5lz1w4s2a4j8ij94s5mb0-nodejs-10.13.0/lib/node_modules/npm/node_modules/npm-cache-filename/test.js
installing /nix/store/679yygasyzw5lz1w4s2a4j8ij94s5mb0-nodejs-10.13.0/lib/node_modules/npm/node_modules/npm-cache-filename/README.md
installing /nix/store/679yygasyzw5lz1w4s2a4j8ij94s5mb0-nodejs-10.13.0/lib/node_modules/npm/node_modules/npm-cache-filename/package.json
installing /nix/store/679yygasyzw5lz1w4s2a4j8ij94s5mb0-nodejs-10.13.0/lib/node_modules/npm/node_modules/npm-cache-filename/LICENSE
installing /nix/store/679yygasyzw5lz1w4s2a4j8ij94s5mb0-nodejs-10.13.0/lib/node_modules/npm/node_modules/npm-ca
builder for '/nix/store/zwrhnxbf7a9ciy59gh3qw7mnrjzjf9f1-nodejs-10.13.0.drv' failed with exit code 2
error: build of '/nix/store/zwrhnxbf7a9ciy59gh3qw7mnrjzjf9f1-nodejs-10.13.0.drv' failed
```
