From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] help2man: 1.47.5 -> 1.47.6
Date: Fri, 09 Mar 2018 16:56:29 +0000
Message-ID: <36593.c371872546@nixpkgs.nixlore.dev>
In-Reply-To: <36593@nixpkgs.nixlore.dev>
References: <36593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36593#issuecomment-371872546
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36593&attempt_id=5f0692c4-0e0b-4251-9ae6-3a925c1b5cf9)

Partial log (click to expand)
```
cannot build derivation '/nix/store/adlgdz719pkwmsb2xi0pc8lbpdjs6k16-stdenv-darwin.drv': 34 dependencies couldn't be built
cannot build derivation '/nix/store/zx369rbba16bdr1ngbvadsn8hsvf89vx-hook.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gzpa4g0p40kykfa4nrb3w5085m9h19r4-stdenv-darwin.drv': 35 dependencies couldn't be built
cannot build derivation '/nix/store/avc0mhl4higd66fjyjlv9iynxqfdbzrz-hook.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/rc5ybbwy392gjmzqvlxnrgzpa8y7bc57-libiconv-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/lzzbswkjipi4qr43zv463gjinvixg30d-perl-5.24.3.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/jrhbmgw5hwvaiwjcngximfphykyna21s-gettext-0.19.8.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/nk5if7wbyjrx8alv8wjp3kxdr48whkp1-perl-LocaleGettext-1.05.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/8qhzlgag6af085hskznj72rz7qc60qw1-help2man-1.47.6.drv': 6 dependencies couldn't be built
error: build of '/nix/store/8qhzlgag6af085hskznj72rz7qc60qw1-help2man-1.47.6.drv' failed
```
