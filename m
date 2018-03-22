From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-2.*: Clean up `libtool` propagation fixes
Date: Thu, 22 Mar 2018 22:09:57 +0000
Message-ID: <37651.c375473966@nixpkgs.nixlore.dev>
In-Reply-To: <37651@nixpkgs.nixlore.dev>
References: <37651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37651#issuecomment-375473966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37651&attempt_id=6c0f303e-23c7-4bb8-a1b8-80cfd9d037cd)

Attempted: guile_2_2, guile_2_0

Partial log (click to expand)
```
cannot build derivation '/nix/store/21xxkm1a72jmclp7p4wck1g8c8vz13dv-gettext-0.19.8.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/qmaf9l0fxmfh2p5f8rn8had20kwfgs9w-libunistring-0.9.9.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/hs1lqaqiwld52n008jlyqbrkqmm318q8-pkg-config-0.29.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/vgymv61mc9qy59nfcplmz6k4war01hhf-boehm-gc-7.6.4.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/zmr48zh2jqd1bbj2khmrsnsz12cc7gkj-perl-LocaleGettext-1.05.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/24zllmvh0bhy7jmkvhk5fznyr0l2zw7z-help2man-1.47.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/w4gcanhzjiikk2hlvdjigyx208agbhhg-libtool-2.4.6.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/x2a64hpsyl7kqkhla4691602jalvl9za-guile-2.0.13.drv': 12 dependencies couldn't be built
cannot build derivation '/nix/store/92fp4y5ahg4b4pn814i8q21m3cr7ysn1-guile-2.2.3.drv': 12 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/92fp4y5ahg4b4pn814i8q21m3cr7ysn1-guile-2.2.3.drv', '/nix/store/x2a64hpsyl7kqkhla4691602jalvl9za-guile-2.0.13.drv' failed
```
