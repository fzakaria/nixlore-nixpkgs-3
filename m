From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Restore cross-patch-shebangs branch
Date: Thu, 01 Nov 2018 19:23:00 +0000
Message-ID: <49608.c435156064@nixpkgs.nixlore.dev>
In-Reply-To: <49608@nixpkgs.nixlore.dev>
References: <49608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49608#issuecomment-435156064
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49608&attempt_id=7e47b375-972d-4847-8356-daf423607482)

Attempted: stdenv

Partial log (click to expand)
```
cannot build derivation '/nix/store/bm6h4jfm47a9jflwp35540d5y36hqmib-help2man-1.47.7.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/h31va0b3c68mpp0s59zf90b92q8j14mz-binutils-wrapper-2.30.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/388i2z4ajfwq6z1wlyviia93c4iin2nc-diffutils-3.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/pnjpb9fq0s0z22npnhiqmkx0m37im5kh-findutils-4.6.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/q57rjagr1jdnyi6nzf0m7jbvlbsp0im8-libtool-2.4.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xp7plrqcfspyxx2l5nykzs00g94gd7by-gcc-wrapper-7.3.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/3541y1xp4agkgryl9s50nmcy83m23ycd-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/gqax93zpb271j8ddlz2k5lcf74qxbd8w-patch-2.7.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/l6agzs3cjqh1xzfgwhacgv3wgs7kwabd-stdenv-linux.drv': 23 dependencies couldn't be built
error: build of '/nix/store/l6agzs3cjqh1xzfgwhacgv3wgs7kwabd-stdenv-linux.drv' failed
```
