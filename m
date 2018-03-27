From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enlightenment: 0.22.2 -> 0.22.3
Date: Tue, 27 Mar 2018 18:08:05 +0000
Message-ID: <37916.c376621296@nixpkgs.nixlore.dev>
In-Reply-To: <37916@nixpkgs.nixlore.dev>
References: <37916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37916#issuecomment-376621296
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37916&attempt_id=1a56bd88-8739-4cf0-b394-fed2d58a34f2)

Attempted: enlightenment

Partial log (click to expand)
```
cannot build derivation '/nix/store/qq9502d360w3cwvqblpxq2alp454h38p-efl-1.20.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9piai2wfkixbrhy3xmrdl3v9r1ig3pqz-gst-plugins-bad-1.12.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/92wjazfxwjpwv6zkqr6xkdxcy1illhny-hook.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1fg77lw52w8pnphmk31ka9d61ys28mw0-enlightenment-0.22.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k96hzvprzw17vkmf5dn439lr3li3axpa-ephoto-1.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/20qw2mq3lggdxl0079hwfc7yir7fgjlf-python2.7-python-efl-1.20.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yz1h0qn80swp3vc5az296ld6f9d1b1y4-rage-0.3.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/gigb5xllll25bi05yvi1if46y3spz92y-terminology-1.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/40m6vishvs20a5hkc8d1rdjfx62dkd0b-econnman-1.1.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/1fg77lw52w8pnphmk31ka9d61ys28mw0-enlightenment-0.22.3.drv', '/nix/store/40m6vishvs20a5hkc8d1rdjfx62dkd0b-econnman-1.1.drv', '/nix/store/gigb5xllll25bi05yvi1if46y3spz92y-terminology-1.1.1.drv', '/nix/store/k96hzvprzw17vkmf5dn439lr3li3axpa-ephoto-1.5.drv', '/nix/store/qq9502d360w3cwvqblpxq2alp454h38p-efl-1.20.7.drv', '/nix/store/yz1h0qn80swp3vc5az296ld6f9d1b1y4-rage-0.3.0.drv' failed
```
