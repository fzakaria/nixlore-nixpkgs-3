From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim wrapper: build with nodejs support
Date: Wed, 07 Nov 2018 20:49:42 +0000
Message-ID: <49884.c436772142@nixpkgs.nixlore.dev>
In-Reply-To: <49884@nixpkgs.nixlore.dev>
References: <49884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49884#issuecomment-436772142
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49884&attempt_id=88524c69-d7ff-4676-959e-fdd7d7153479)

Attempted: neovim

Partial log (click to expand)
```
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: which@^1.2.14 (node_modules/which):
npm WARN optional SKIPPING OPTIONAL DEPENDENCY: request to https://registry.npmjs.org/which failed: cache mode is 'only-if-cached' but no cached response available.

up to date in 0.743s
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8gyn7p130b0jxrcry3wzcb3s2i7wwfzy-node-neovim-4.2.1
patching script interpreter paths in /nix/store/8gyn7p130b0jxrcry3wzcb3s2i7wwfzy-node-neovim-4.2.1
checking for references to /build in /nix/store/8gyn7p130b0jxrcry3wzcb3s2i7wwfzy-node-neovim-4.2.1...
cannot build derivation '/nix/store/g64vvl12xiji2ph5qdqvadsqnancf5vy-neovim-0.3.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/g64vvl12xiji2ph5qdqvadsqnancf5vy-neovim-0.3.1.drv' failed
```
