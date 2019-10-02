From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs: 2019-10-01
Date: Wed, 02 Oct 2019 18:26:33 +0000
Message-ID: <70217.r296437097@nixpkgs.nixlore.dev>
In-Reply-To: <70217@nixpkgs.nixlore.dev>
References: <70217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70217#pullrequestreview-296437097
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

bcachefs (linux) commit seems to be broken.
```
fatal: reference is not a tree: 380885b0b8c38dc770c48602325de77171acc419
Unable to checkout 380885b0b8c38dc770c48602325de77171acc419 from https://evilpiepirate.org/git/bcachefs.git.
builder for '/nix/store/bhc7pfc4b08cscy241iyap6yfj30rgc1-bcachefs-380885b.drv' failed with exit code 1
cannot build derivation '/nix/store/f1bfl4ncywjh7wzk2b4ng2l3jxbblz1x-linux-5.2.2019.10.01.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pa50w8ida032lkz3154p7l9idffadc7g-nixos-system-machine-20.03.git.c18e6fb.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jyqid607yp72gjdd0iry307rqg66c8rk-nixos-vm.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/la7nbvy3iygs0yd22wq7887zh51znknm-nixos-test-driver-bcachefs.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p01ajjgh2292mf4yq5hpdajm6w3jsrgq-vm-test-run-bcachefs.drv': 1 dependencies couldn't be built
error: build of '/nix/store/p01ajjgh2292mf4yq5hpdajm6w3jsrgq-vm-test-run-bcachefs.drv' failed
```
