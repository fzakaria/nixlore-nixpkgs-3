From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guile-1.8: Fix and clean up `libtool` propagation fixes
Date: Wed, 21 Mar 2018 19:54:56 +0000
Message-ID: <37589.c375074826@nixpkgs.nixlore.dev>
In-Reply-To: <37589@nixpkgs.nixlore.dev>
References: <37589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37589#issuecomment-375074826
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37589&attempt_id=5d22190e-0a9a-416e-9c31-8a0a567d2df0)

Attempted: lilypond, guile_2_2, guile_2_0, guile_1_8

Partial log (click to expand)
```
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/p87hxp1xszniv64q5hps3cgzn8dc249p-guile-2.2.3/include/guile/2.2'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 libguile.h '/nix/store/p87hxp1xszniv64q5hps3cgzn8dc249p-guile-2.2.3/include/guile/2.2'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/mkdir -p '/nix/store/p87hxp1xszniv64q5hps3cgzn8dc249p-guile-2.2.3/share/guile/2.2'
 /nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -m 644 libguile/guile-procedures.txt '/nix/store/p87hxp1xszniv64q5hps3cgzn8dc249p-guile-2.2.3/share/guile/2.2'
make[3]: Leaving directory '/private/tmp/nix-build-guile-2.2.3.drv-0/guile-2.2.3'
make[2]: Leaving directory '/private/tmp/nix-build-guile-2.2.3.drv-0/guile-2.2.3'
make[1]: Leaving directory '/private/tmp/nix-build-guile-2.2.3.drv-0/guile-2.2.3'
sed: can't read /nix/store/p87hxp1xszniv64q5hps3cgzn8dc249p-guile-2.2.3/lib/pkgconfig/guile-*.pc: No such file or directory
builder for '/nix/store/8rcfxzc4agy469zkndg297qyp1f27000-guile-2.2.3.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/8rcfxzc4agy469zkndg297qyp1f27000-guile-2.2.3.drv', '/nix/store/a5ms1xhg4dh3n30yalrp6lfhy3c2yz63-lilypond-2.18.2.drv', '/nix/store/l6ky331lrfxkxnxjzw3ajr94whlcshdg-guile-2.0.13.drv', '/nix/store/zyxfx7alkrxqcrj7lk4ajnps96kx8pv3-guile-1.8.8.drv' failed
```
