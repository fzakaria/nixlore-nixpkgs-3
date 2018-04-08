From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: 1.10.24 -> 1.12.6
Date: Sun, 08 Apr 2018 02:23:54 +0000
Message-ID: <38581.c379513970@nixpkgs.nixlore.dev>
In-Reply-To: <38581@nixpkgs.nixlore.dev>
References: <38581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38581#issuecomment-379513970
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38581&attempt_id=da4c1727-3ea8-490b-bc68-7547cdd7666f)

Attempted: dbus

Partial log (click to expand)
```
cannot build derivation '/nix/store/d1476w13v0gwj36l7slll0xf1w1xjxfz-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/i9pakn1afafm0n10n4bi0a3dacw819vc-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/5kk3sgshqsh87y1y9mbwscpxprghzc2d-python-2.7.14.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/4pa0c0k0brwg61k1by209pnwqj0xf1mb-libxml2-2.9.7.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/6g15r95dlxzbr4hkpxc4jq6cmwc933x2-xcb-proto-1.12.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/4nhiiw9z31ak80v2x0hn5vl61szcbk4n-libxslt-1.1.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/wlm53qpvh2lhbfi8sw33d7vx8j4yr558-libxcb-1.12.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/qixwm84xgfzg782kkdmvpv1pr8sjjfsr-libX11-1.6.5.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/g6vnqzr0dgxf015s4c72i97k5bzwngbm-dbus-1.12.6.drv': 8 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/g6vnqzr0dgxf015s4c72i97k5bzwngbm-dbus-1.12.6.drv' failed
```
