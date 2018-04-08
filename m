From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus-glib: 0.108 -> 0.110
Date: Sun, 08 Apr 2018 03:16:23 +0000
Message-ID: <38582.c379516431@nixpkgs.nixlore.dev>
In-Reply-To: <38582@nixpkgs.nixlore.dev>
References: <38582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38582#issuecomment-379516431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38582&attempt_id=a40f2495-ee0a-47d9-9761-c93e64b9825d)

Attempted: dbus-glib

Partial log (click to expand)
```
cannot build derivation '/nix/store/5kk3sgshqsh87y1y9mbwscpxprghzc2d-python-2.7.14.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/0qgi55297bbv3k4nbcqgn7k82daiymkh-glib-2.56.0.drv': 11 dependencies couldn't be built
cannot build derivation '/nix/store/4pa0c0k0brwg61k1by209pnwqj0xf1mb-libxml2-2.9.7.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/6g15r95dlxzbr4hkpxc4jq6cmwc933x2-xcb-proto-1.12.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/4nhiiw9z31ak80v2x0hn5vl61szcbk4n-libxslt-1.1.32.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/wlm53qpvh2lhbfi8sw33d7vx8j4yr558-libxcb-1.12.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/qixwm84xgfzg782kkdmvpv1pr8sjjfsr-libX11-1.6.5.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/jmmcph47gvxhxxqi4gr03r8ihvap73xk-dbus-1.10.24.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/jzgar3nnm9lj9vpgqrqp9ifhrk8ljrqz-dbus-glib-0.110.drv': 9 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/jzgar3nnm9lj9vpgqrqp9ifhrk8ljrqz-dbus-glib-0.110.drv' failed
```
