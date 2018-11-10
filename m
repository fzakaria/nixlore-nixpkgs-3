From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroku: 7.16.0 -> 7.18.2
Date: Sat, 10 Nov 2018 01:24:47 +0000
Message-ID: <50096.c437544842@nixpkgs.nixlore.dev>
In-Reply-To: <50096@nixpkgs.nixlore.dev>
References: <50096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50096#issuecomment-437544842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50096&attempt_id=b91fd91e-9471-4a35-ba32-d36ff14d37af)

Attempted: heroku

Partial log (click to expand)
```
installing /nix/store/7yy0pk97zzpl7462nkb1c27axik44356-nodejs-10.12.0/lib/node_modules/npm/node_modules/npm-install-checks/index.js
installing /nix/store/7yy0pk97zzpl7462nkb1c27axik44356-nodejs-10.12.0/lib/node_modules/npm/node_modules/npm-install-checks/CHANGELOG.md
installing /nix/store/7yy0pk97zzpl7462nkb1c27axik44356-nodejs-10.12.0/lib/node_modules/npm/node_modules/npm-cache-filename/test.js
installing /nix/store/7yy0pk97zzpl7462nkb1c27axik44356-nodejs-10.12.0/lib/node_modules/npm/node_modules/npm-cache-filename/README.md
installing /nix/store/7yy0pk97zzpl7462nkb1c27axik44356-nodejs-10.12.0/lib/node_modules/npm/node_modules/npm-cache-filename/package.json
installing /nix/store/7yy0pk97zzpl7462nkb1c27axik44356-nodejs-10.12.0/lib/node_modules/npm/node_modules/npm-cache-filename/LICENSE
installing /nix/store/7yy0pk97zzpl7462nkb1c27axik44356-nodejs-10.12.0/lib/node_modules/npm/node_modules/npm-ca
builder for '/nix/store/3fj2nalx4xkjqsi5xg4288n1c7w1kwzv-nodejs-10.12.0.drv' failed with exit code 2
cannot build derivation '/nix/store/z770rh2mjknkrdqgq1v758wrj0fi23p7-heroku-7.18.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/z770rh2mjknkrdqgq1v758wrj0fi23p7-heroku-7.18.2.drv' failed
```
