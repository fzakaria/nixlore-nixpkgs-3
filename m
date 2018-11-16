From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nodePackages: 8_x -> 10_x
Date: Fri, 16 Nov 2018 17:26:30 +0000
Message-ID: <50003.c439466153@nixpkgs.nixlore.dev>
In-Reply-To: <50003@nixpkgs.nixlore.dev>
References: <50003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50003#issuecomment-439466153
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50003&attempt_id=51a216fa-3be7-4246-b89f-3a675f25b4cb)

Attempted: create-cycle-app

The following builds were skipped because they don't evaluate on aarch64-linux: sage

Partial log (click to expand)
```
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: request to https://registry.npmjs.org/jsverify failed: cache mode is 'only-if-cached' but no cached response available.
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: snabbdom-to-html@^3.3.0 (node_modules/snabbdom-to-html):
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: request to https://registry.npmjs.org/snabbdom-to-html failed: cache mode is 'only-if-cached' but no cached response available.

up to date in 1.336s
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ajn589cvvwsadn7daiqkklr698pw0464-node-create-cycle-app-5.0.0
patching script interpreter paths in /nix/store/ajn589cvvwsadn7daiqkklr698pw0464-node-create-cycle-app-5.0.0
checking for references to /build in /nix/store/ajn589cvvwsadn7daiqkklr698pw0464-node-create-cycle-app-5.0.0...
/nix/store/ajn589cvvwsadn7daiqkklr698pw0464-node-create-cycle-app-5.0.0
```
