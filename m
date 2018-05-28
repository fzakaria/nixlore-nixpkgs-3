From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GHCJS darwin fixes
Date: Mon, 28 May 2018 19:09:04 +0000
Message-ID: <41120.c392588548@nixpkgs.nixlore.dev>
In-Reply-To: <41120@nixpkgs.nixlore.dev>
References: <41120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41120#issuecomment-392588548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41120&attempt_id=348e0e6f-13c6-4fd0-b294-711ac9454ce8)

Attempted: haskell.compiler.ghcjs, haskell.compiler.ghcjs82, haskell.compiler.ghcjs84

Partial log (click to expand)
```
cannot build derivation '/nix/store/p04r4bkwazpy4niyyam9mx7b15fnqc78-wai-websockets-3.0.1.2.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/dkgkwpk4ggd8fwhw0hscn5db083f6dgn-conduit-1.3.0.2.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/43295yypfshlaxvb4zcw1xmmb6xhkd7q-ghcjs-8.4.0.1.drv': 51 dependencies couldn't be built
cannot build derivation '/nix/store/js73g59pnkfhcvv5djsbn60hgl45n4c2-kan-extensions-5.1.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/iq6kwfb3vl57lhf4j04xq34lpa51whlf-ghcjs.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/a3m6vzk7hkcmbn43idygvnbra4p0xfj6-lens-4.16.1.drv': 36 dependencies couldn't be built
cannot build derivation '/nix/store/b7g2xa9rir5kxfbg0lpqdrcz7j2jcic5-yaml-0.8.30.drv': 16 dependencies couldn't be built
cannot build derivation '/nix/store/f1cyjixbhkz9i5jyg5xvqv1idb6i289c-ghcjs-8.2.0.1.drv': 54 dependencies couldn't be built
cannot build derivation '/nix/store/2inv3n5zfm70zyhig02drp35r3ak0har-ghcjs.drv': 5 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/2inv3n5zfm70zyhig02drp35r3ak0har-ghcjs.drv', '/nix/store/iq6kwfb3vl57lhf4j04xq34lpa51whlf-ghcjs.drv' failed
```
