From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: enable optimizations
Date: Thu, 12 Jul 2018 22:40:18 +0000
Message-ID: <43442.c404672715@nixpkgs.nixlore.dev>
In-Reply-To: <43442@nixpkgs.nixlore.dev>
References: <43442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43442#issuecomment-404672715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43442&attempt_id=34a43970-7912-4cd8-8b56-8676126a3faf)

Attempted: python

Partial log (click to expand)
```
cannot build derivation '/nix/store/q52d46p2pn1n7j9sdlj026p2sw8qh1wf-python-2.7.15.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/51l8zz3492nhd81crmywfrxw8dxiy31h-libtool-2.4.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/fzzcy71yps97c1zbgmn9ghd8zy0aqvwj-hook.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/49g5wc9ici5hiw5dkx7a5rsbdzy5il90-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/bh7kcpgdbqh0qnd59wkg4ab9nw1whvkp-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/3zkaa0hlii6rl4y7kms68m8zrglrfmr4-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/dq2lbvnjwdvl5nzc6c6qp59wk1rc6bfr-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/jymfkn4gv2bx1kfysy33v29wqir1iahv-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/p9jaqmm84rw418vywa6j1zdkbw7wf1vl-python-2.7.15.drv': 15 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/p9jaqmm84rw418vywa6j1zdkbw7wf1vl-python-2.7.15.drv' failed
```
