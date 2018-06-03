From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix GHCJS 8.4/8.2 in sandboxed builds
Date: Sun, 03 Jun 2018 17:37:03 +0000
Message-ID: <41411.c394178222@nixpkgs.nixlore.dev>
In-Reply-To: <41411@nixpkgs.nixlore.dev>
References: <41411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41411#issuecomment-394178222
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41411&attempt_id=43ee5a61-13c3-4653-a83a-6a7c1fff6b44)

Attempted: haskell.compiler.ghcjs

Partial log (click to expand)
```
builder for '/nix/store/bqfh84zj0bbd0kcz3ln4yvfrpvz66d6v-configured-ghcjs-src.drv' failed with exit code 1
cannot build derivation '/nix/store/jqdwpn6qgl4kygp80y0hlmijzr7fzvrr-haddock-library-ghcjs-1.4.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/flq9kxci9wqgphxcm2jymm60qd2dh340-template-haskell-ghcjs-2.12.0.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b2j99ziz98cx2jpimndwrgz6nshlv70w-ghci-ghcjs-8.2.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zwf37qwj0yi73r2l5qi6haz3rkh26zww-ghc-api-ghcjs-8.2.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/0cs30mkj6pz4v2bwbihnrzhc2kf48zss-ghcjs-th-0.1.0.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/5b4ylzsbvj0pxcxr8f872yig2w5v4109-haddock-api-ghcjs-2.18.1.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/z4xyyn39bmkfk0icsiw7jc188ws2g37m-ghcjs-8.2.0.1.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/cjhaxwx2ccqrasq3waa44plibnhp5mxy-ghcjs-8.2.0.1.drv': 2 dependencies couldn't be built
error: build of '/nix/store/cjhaxwx2ccqrasq3waa44plibnhp5mxy-ghcjs-8.2.0.1.drv' failed
```
