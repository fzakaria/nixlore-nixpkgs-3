From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nodePackages: 8_x -> 10_x
Date: Fri, 16 Nov 2018 17:27:07 +0000
Message-ID: <50003.c439466352@nixpkgs.nixlore.dev>
In-Reply-To: <50003@nixpkgs.nixlore.dev>
References: <50003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50003#issuecomment-439466352
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50003&attempt_id=06b22bf8-74cb-486c-af70-11725c088f96)

Attempted: create-cycle-app

The following builds were skipped because they don't evaluate on x86_64-darwin: sage

Partial log (click to expand)
```
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: request to https://registry.npmjs.org/jsverify failed: cache mode is 'only-if-cached' but no cached response available.
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: snabbdom-to-html@^3.3.0 (node_modules/snabbdom-to-html):
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: request to https://registry.npmjs.org/snabbdom-to-html failed: cache mode is 'only-if-cached' but no cached response available.

audited 258 packages in 2.045s
found 0 vulnerabilities

post-installation fixup
patching script interpreter paths in /nix/store/vydk3sljm8qf3d8nl9jcxqhm4qv9qyqy-node-create-cycle-app-5.0.0
/nix/store/vydk3sljm8qf3d8nl9jcxqhm4qv9qyqy-node-create-cycle-app-5.0.0
```
