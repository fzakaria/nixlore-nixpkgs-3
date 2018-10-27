From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.8.0 -> 1.8.1
Date: Sat, 27 Oct 2018 13:23:27 +0000
Message-ID: <49246.c433619884@nixpkgs.nixlore.dev>
In-Reply-To: <49246@nixpkgs.nixlore.dev>
References: <49246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49246#issuecomment-433619884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49246&attempt_id=08b49eea-c369-4703-85f4-83863befd4ba)

Attempted: unbound

Partial log (click to expand)
```
cannot build derivation '/nix/store/58qgihiy7zyc501zvqlxvh4wx614j5w8-dns-root-data-2017-10-24.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/73b31rg30ayf6121c4gm8h5zci1pzshi-expat-2.2.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bca12rx7cnv613spajz5qqps27prbx5h-gnum4-1.4.18.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/f9m2lhqqbgc906xvf13a8fmbrfkyk241-hook.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bz79jzn6f3f4dgi8q7hklwpmjy19mwh8-perl-5.28.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/v46i39q881smsmvlyknjshv5n2yd3hm6-nettle-3.4.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/bf7512yl89ql16hwssjn12frm7vi6ij9-openssl-1.0.2p.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/96n4wd2589ddrgq5dy1pwm6qvws6656l-libevent-2.1.8.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/l4fgvqgv0nf46pbjh5r7kvm1andd5lwg-unbound-1.8.1.drv': 7 dependencies couldn't be built
error: build of '/nix/store/l4fgvqgv0nf46pbjh5r7kvm1andd5lwg-unbound-1.8.1.drv' failed
```
