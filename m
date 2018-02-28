From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.6 -> 5.2.8
Date: Wed, 28 Feb 2018 17:43:15 +0000
Message-ID: <36127.c369321045@nixpkgs.nixlore.dev>
In-Reply-To: <36127@nixpkgs.nixlore.dev>
References: <36127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36127#issuecomment-369321045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36127&attempt_id=84758851-9ec5-4fe1-ae49-cc1e9bcf964a)

Partial log (click to expand)
```
  LD [M]  net/bridge/br_netfilter.o
  CC [M]  net/caif/caif_dev.o
  CC [M]  drivers/gpu/drm/ttm/ttm_module.o
  CC [M]  net/caif/cfcnfg.o
  CC [M]  drivers/gpu/drm/ttm/ttm_object.o
  CC [M]  drivers/gpu/drm/ttm/ttm_lock.o
building of ‘/nix/store/sf2ms0kqnd98c565r6mkk3a8i116jznv-linux-4.15.7.drv’ timed out after 1800 seconds
cannot build derivation ‘/nix/store/lzcgnnwnh98a9d81ac9mwknw57q479dq-VirtualBox-GuestAdditions-5.2.8-4.15.7.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/0qxpnx0yzvwc7d1w9ia52jjlq4dgnbh4-virtualbox-modules-5.2.8-4.15.7.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/0qxpnx0yzvwc7d1w9ia52jjlq4dgnbh4-virtualbox-modules-5.2.8-4.15.7.drv’, ‘/nix/store/24f7h4ncjwk7d6p4zqflngl25bdd4y45-VirtualBox-GuestAdditions-5.2.8-4.14.23.drv’, ‘/nix/store/9167kak64xj081vvnm79qi15rk1x6xbr-virtualbox-modules-5.2.8-4.14.23.drv’, ‘/nix/store/lzcgnnwnh98a9d81ac9mwknw57q479dq-VirtualBox-GuestAdditions-5.2.8-4.15.7.drv’ failed
```
