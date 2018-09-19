From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libatomic_ops: 7.6.4 -> 7.6.6
Date: Wed, 19 Sep 2018 22:13:54 +0000
Message-ID: <46253.c422976426@nixpkgs.nixlore.dev>
In-Reply-To: <46253@nixpkgs.nixlore.dev>
References: <46253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46253#issuecomment-422976426
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46253&attempt_id=be259f6e-8b52-40f8-ae43-5086ffca1bc2)

Attempted: boehmgc

Partial log (click to expand)
```
cannot build derivation '/nix/store/40qfc0rqc05lz3a228p4dpmzx34cxsyh-perl-5.28.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/gf2kqgkp29kl7dm54wil5i70fhi35gjc-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/8vahfvw3hsrrnwl8hagn23y5wfnkzma8-openssl-1.0.2p.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/q3hic5qy9ahmk4rx4w79lrb1rr84j839-libssh2-1.8.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/vbb7d8gvyq40x3917hrbfn7q6nl3xd94-nghttp2-1.32.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/jxv994dmlciv5d24cljf2akgvvg9wcsh-curl-7.61.1.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/2h1fafki5zi5nyay95f1g4xnawj7la97-libatomic_ops-7.6.6.tar.gz.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/rhljx6r3s4p2kbm965z93apx7cfzz3ni-libatomic_ops-7.6.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/fwc4jpmyzish3kifdjxc0qfyvvc3waf1-boehm-gc-7.6.6.drv': 4 dependencies couldn't be built
error: build of '/nix/store/fwc4jpmyzish3kifdjxc0qfyvvc3waf1-boehm-gc-7.6.6.drv' failed
```
