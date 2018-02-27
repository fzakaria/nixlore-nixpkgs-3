From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/63] Python: last major updates package set
Date: Tue, 27 Feb 2018 00:43:21 +0000
Message-ID: <35680.c368704651@nixpkgs.nixlore.dev>
In-Reply-To: <35680@nixpkgs.nixlore.dev>
References: <35680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35680#issuecomment-368704651
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35680&attempt_id=5e79baf4-0acd-44a0-ad2e-70265e9f7ecc)

Partial log (click to expand)
```
cannot build derivation '/nix/store/rj28b3ql466nvynjl9zvfivrgma5bpwn-ICU-osx-10.10.5.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/pxqkphvx7sqs4s1x8id5k1yq97q8aqmd-flex-2.6.4.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/mnc7bwibdc6gf8kpq6ww8z7x12583mza-CF-osx-10.10.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/12gl62p1z7pf7sykhpl93n2n5in7rz8h-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/sm5ml0ypxk9gsdpd6lc77k06rj38d6jw-python-2.7.14.drv': 14 dependencies couldn't be built
cannot build derivation '/nix/store/d7k68422ld83bgxza6fv3fmvydr4ia46-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/bh99cw5sn213hxlpnxb20bx3xiixm1na-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/6vsyvfg3kfhsr146rdyppljzrg0sq7fz-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/ki598si2afaxp2517ilisx6664l8d8fq-python-2.7.14.drv': 15 dependencies couldn't be built
error: build of '/nix/store/ki598si2afaxp2517ilisx6664l8d8fq-python-2.7.14.drv' failed
```
