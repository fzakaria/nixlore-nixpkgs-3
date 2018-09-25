From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-10_x: 10.9.0 -> 10.11.0
Date: Tue, 25 Sep 2018 21:27:10 +0000
Message-ID: <47352.c424507426@nixpkgs.nixlore.dev>
In-Reply-To: <47352@nixpkgs.nixlore.dev>
References: <47352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47352#issuecomment-424507426
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47352&attempt_id=d553cf0b-9e90-488f-a975-8fe746d29b03)

Attempted: nodejs-10_x

Partial log (click to expand)
```
installing /nix/store/pjdp1vhjj1aqdkpypzwbd42w36l9wdxl-nodejs-10.11.0/lib/node_modules/npm/node_modules/normalize-package-data/lib/make_warning.js
installing /nix/store/pjdp1vhjj1aqdkpypzwbd42w36l9wdxl-nodejs-10.11.0/lib/node_modules/npm/node_modules/normalize-package-data/lib/fixer.js
installing /nix/store/pjdp1vhjj1aqdkpypzwbd42w36l9wdxl-nodejs-10.11.0/lib/node_modules/npm/node_modules/normalize-package-data/lib/extract_description.js
installing /nix/store/pjdp1vhjj1aqdkpypzwbd42w36l9wdxl-nodejs-10.11.0/lib/node_modules/npm/node_modules/nopt/README.md
installing /nix/store/pjdp1vhjj1aqdkpypzwbd42w36l9wdxl-nodejs-10.11.0/lib/node_modules/npm/node_modules/nopt/package.json
installing /nix/store/pjdp1vhjj1aqdkpypzwbd42w36l9wdxl-nodejs-10.11.0/lib/node_modules/npm/node_modules/nopt/LICENSE
installing /nix/store/pjdp1vhjj1aqdkpypzwbd42w36l9wdxl-nodejs-10.11.0/lib/node_modules/npm/node_modules/nopt/CHANGELOG.md
installing /nix/sto
builder for '/nix/store/dg58hp3kzr54r8aabi3cig405c36n3mg-nodejs-10.11.0.drv' failed with exit code 2
error: build of '/nix/store/dg58hp3kzr54r8aabi3cig405c36n3mg-nodejs-10.11.0.drv' failed
```
