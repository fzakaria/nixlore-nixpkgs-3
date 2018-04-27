From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python35, python36: fix reading large files on darwin
Date: Fri, 27 Apr 2018 23:07:40 +0000
Message-ID: <39627.c385115652@nixpkgs.nixlore.dev>
In-Reply-To: <39627@nixpkgs.nixlore.dev>
References: <39627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39627#issuecomment-385115652
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39627&attempt_id=ae77a25a-bf99-4c8e-8029-e8cb081f8d52)

Attempted: python35, python36

Partial log (click to expand)
```
cannot build derivation '/nix/store/k2chqf2s2546yp60hdgzk9yvrqi66ws3-flex-2.6.4.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/fsyb5xzhii16xc6fpm9b4n98jirav25k-CF-osx-10.10.5.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/24c9p4fmag96cynsg3vnhmw85vfazmgj-bootstrap_cmds-dev-tools-7.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/rl6xhk56ycy32zl1h3firwgx1miny1a7-python-2.7.14.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/9fv17nf84liz87fbkwn9bzv2yc3g1f8l-xnu-osx-10.11.6.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/cm8v97r2yw1an98kaccb6z0i3kxv3ahv-IOKit-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/3gn4xz8pyvhrmwancmz2b4327rcyiq6x-configd-osx-10.8.5.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/ffn095mzpdls04pmzcxps8q3bv7j73a2-python3-3.5.5.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/s39nsiph63l9mv6v6qkqrlgxprdl8nw2-python3-3.6.5.drv': 10 dependencies couldn't be built
error: build of '/nix/store/ffn095mzpdls04pmzcxps8q3bv7j73a2-python3-3.5.5.drv', '/nix/store/s39nsiph63l9mv6v6qkqrlgxprdl8nw2-python3-3.6.5.drv' failed
```
