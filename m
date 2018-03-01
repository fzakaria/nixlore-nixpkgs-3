From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2c: 0.16 -> 1.0.3
Date: Thu, 01 Mar 2018 15:44:55 +0000
Message-ID: <35992.c369633450@nixpkgs.nixlore.dev>
In-Reply-To: <35992@nixpkgs.nixlore.dev>
References: <35992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35992#issuecomment-369633450
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35992&attempt_id=d62e57d4-b36e-4e72-9f7e-a97624f42b7c)

Partial log (click to expand)
```
cannot build derivation '/nix/store/vr0wvsra71cfm1gbqhsmkd7mxwsa0lp8-perl-5.24.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zm13i1f280chqhh8mccxy8yhain0yydb-autoconf-2.69.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/88wn2y2ljm72gffwshaldbd6qpd39szh-gettext-0.19.8.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pd1ij3n25yjl5d6558k2ygby4whxq6kd-automake-1.16.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/griz678wlr41gi24n7kh2dvv4z19svj2-perl-LocaleGettext-1.05.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/zkkyw2wmxic07jlb7hwbyqrhmi1yqx47-help2man-1.47.5.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/jzvca2icm5gkb702zsz3imdhf1n7zryd-libtool-2.4.6.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/am1fwv45fnpvrlb0qw7svx0cc1nbs81s-hook.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/4h4x812szdvnvhgvr9k4glic46w8m3hn-re2c-1.0.3.drv': 2 dependencies couldn't be built
error: build of '/nix/store/4h4x812szdvnvhgvr9k4glic46w8m3hn-re2c-1.0.3.drv' failed
```
