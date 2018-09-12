From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl: 1.1.0 -> 1.1.1
Date: Wed, 12 Sep 2018 19:18:43 +0000
Message-ID: <46524.c420766393@nixpkgs.nixlore.dev>
In-Reply-To: <46524@nixpkgs.nixlore.dev>
References: <46524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46524#issuecomment-420766393
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46524&attempt_id=030838da-df37-4d0a-a680-6e63072f10e9)

Attempted: ldns, nodejs-10_x, tor, powerline-rs

Partial log (click to expand)
```
installing /nix/store/mxczbbwrkp1sgk4hhbhp8n9mkjb3rm6b-nodejs-10.9.0/lib/node_modules/npm/node_modules/normalize-package-data/lib/make_warning.js
installing /nix/store/mxczbbwrkp1sgk4hhbhp8n9mkjb3rm6b-nodejs-10.9.0/lib/node_modules/npm/node_modules/normalize-package-data/lib/fixer.js
installing /nix/store/mxczbbwrkp1sgk4hhbhp8n9mkjb3rm6b-nodejs-10.9.0/lib/node_modules/npm/node_modules/normalize-package-data/lib/extract_description.js
installing /nix/store/mxczbbwrkp1sgk4hhbhp8n9mkjb3rm6b-nodejs-10.9.0/lib/node_modules/npm/node_modules/nopt/README.md
installing /nix/store/mxczbbwrkp1sgk4hhbhp8n9mkjb3rm6b-nodejs-10.9.0/lib/node_modules/npm/node_modules/nopt/package.json
installing /nix/store/mxczbbwrkp1sgk4hhbhp8n9mkjb3rm6b-nodejs-10.9.0/lib/node_modules/npm/node_modules/nopt/LICENSE
installing /nix/store/mxczbbwrkp1sgk4hhbhp8n9mkjb3rm6b-nodejs-10.9.0/lib/node_modules/npm/node_modules/nopt/CHANGELOG.md
installing /nix/store/mxczbbwrkp1sgk4hhbhp8n9mkjb3rm6b-nodejs-10.9.0/lib/node_modules/npm/node_modules/nopt/.travis.ym
builder for '/nix/store/iidhwkyf0zgi8iy1xg2r8v0nf15m8bkf-nodejs-10.9.0.drv' failed with exit code 2
error: build of '/nix/store/iidhwkyf0zgi8iy1xg2r8v0nf15m8bkf-nodejs-10.9.0.drv' failed
```
