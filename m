From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim wrapper: build with nodejs support
Date: Wed, 07 Nov 2018 20:44:36 +0000
Message-ID: <49884.c436770648@nixpkgs.nixlore.dev>
In-Reply-To: <49884@nixpkgs.nixlore.dev>
References: <49884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49884#issuecomment-436770648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49884&attempt_id=e908c72c-c7a2-46e1-bb2c-1f9ae373bf19)

Attempted: neovim

Partial log (click to expand)
```
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: which@^1.2.14 (node_modules/which):
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: request to https://registry.npmjs.org/which failed: cache mode is 'only-if-cached' but no cached response available.

up to date in 0.51s
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fhmp7164mf7pmvin72z3qxiwv6p8ps9p-node-neovim-4.2.1
patching script interpreter paths in /nix/store/fhmp7164mf7pmvin72z3qxiwv6p8ps9p-node-neovim-4.2.1
checking for references to /build in /nix/store/fhmp7164mf7pmvin72z3qxiwv6p8ps9p-node-neovim-4.2.1...
building '/nix/store/wbj5845nr8klcmn9nkpnvhgvn7bq29hx-neovim-0.3.1.drv'...
/nix/store/8p7plam6zmywj9aqvkb3fp75m6f390d0-neovim-0.3.1
```
