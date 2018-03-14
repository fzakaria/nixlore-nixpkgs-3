From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Make "localizations" sane again
Date: Wed, 14 Mar 2018 23:45:18 +0000
Message-ID: <37012.c373211958@nixpkgs.nixlore.dev>
In-Reply-To: <37012@nixpkgs.nixlore.dev>
References: <37012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37012#issuecomment-373211958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37012&attempt_id=d11284af-9d00-4e2e-a427-157e32e71d70)

Attempted: gettext, libiconv

The following builds were skipped because they don't evaluate on aarch64-linux: darwin.libiconv

Partial log (click to expand)
```
cannot build derivation '/nix/store/wi9hlarrigqwww4grplsnz5g0nsjh6z4-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/mqqc508gyxv3l0y16szb0qz7wm8mwvhj-ed-1.14.2.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/anlnl09bv7r98qb8b6kh3rahczs8596q-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/598csxjgxxcys0aw9l7032w1xfpqi8k4-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/7zbfjb02sbcjxl7knfhvdsppg085lzm3-patch-2.7.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/5n15lfxd58nlkfj0aimqj4m5qbygwyvs-stdenv-linux.drv': 25 dependencies couldn't be built
cannot build derivation '/nix/store/jp0xj8plhpjpmn6pnv60vwxahn7brw74-stdenv-linux.drv': 25 dependencies couldn't be built
cannot build derivation '/nix/store/ikdnsi6v05fq7mfbzzd669rd56x0vmv1-gettext-0.19.8.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/r6wwlk30m79g91xgkgx0a2ylk65pigis-glibc-iconv-2.26-131.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/ikdnsi6v05fq7mfbzzd669rd56x0vmv1-gettext-0.19.8.drv', '/nix/store/r6wwlk30m79g91xgkgx0a2ylk65pigis-glibc-iconv-2.26-131.drv' failed
```
