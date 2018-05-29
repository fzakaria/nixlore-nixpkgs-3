From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GHCJS darwin fixes
Date: Tue, 29 May 2018 21:28:24 +0000
Message-ID: <41120.c392951236@nixpkgs.nixlore.dev>
In-Reply-To: <41120@nixpkgs.nixlore.dev>
References: <41120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41120#issuecomment-392951236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41120&attempt_id=838597e2-a7c4-409b-952d-75c7adab101d)

Attempted: haskell.compiler.ghcjs, haskell.compiler.ghcjs82, haskell.compiler.ghcjs84

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/1sywd60cc09ly74ygqn74f01b7vrnch6-wai-websockets-3.0.1.2
checking for references to /build in /nix/store/1sywd60cc09ly74ygqn74f01b7vrnch6-wai-websockets-3.0.1.2...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/flmvyf465ia1j6zy16g1739wqk4rib18-wai-websockets-3.0.1.2-doc
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/flmvyf465ia1j6zy16g1739wqk4rib18-wai-websockets-3.0.1.2-doc
checking for references to /build in /nix/store/flmvyf465ia1j6zy16g1739wqk4rib18-wai-websockets-3.0.1.2-doc...
cannot build derivation '/nix/store/wqplq25783fwfdfa6y47w7ribf2bh8kn-ghcjs-8.4.0.1.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/1gl9qni818fqpk54d9v45g8d9asmp253-ghcjs.drv': 2 dependencies couldn't be built
error: build of '/nix/store/1gl9qni818fqpk54d9v45g8d9asmp253-ghcjs.drv', '/nix/store/cmcwrifc4lip4s84wixx8s8xyifqzfnh-ghcjs.drv' failed
```
