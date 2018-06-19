From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsl: 2.4 -> 2.5
Date: Tue, 19 Jun 2018 18:53:08 +0000
Message-ID: <42256.c398506811@nixpkgs.nixlore.dev>
In-Reply-To: <42256@nixpkgs.nixlore.dev>
References: <42256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42256#issuecomment-398506811
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42256&attempt_id=599a8068-305a-49cb-9b07-485263c5eb90)

Attempted: gsl

Partial log (click to expand)
```
 /nix/store/phl4rr4zq1ydz4v3h4r1pkwnk81gq3ss-coreutils-8.29/bin/mkdir -p '/nix/store/fapy6g91snawwqj8zgf4m7fck4kqwffb-gsl-2.5/include/gsl'
 /nix/store/phl4rr4zq1ydz4v3h4r1pkwnk81gq3ss-coreutils-8.29/bin/install -c -m 644 gsl_math.h gsl_pow_int.h gsl_nan.h gsl_machine.h gsl_mode.h gsl_precision.h gsl_types.h gsl_version.h gsl_minmax.h gsl_inline.h '/nix/store/fapy6g91snawwqj8zgf4m7fck4kqwffb-gsl-2.5/include/gsl'
make[2]: Leaving directory '/private/tmp/nix-build-gsl-2.5.drv-0/gsl-2.5'
make[1]: Leaving directory '/private/tmp/nix-build-gsl-2.5.drv-0/gsl-2.5'
post-installation fixup
gzipping man pages under /nix/store/fapy6g91snawwqj8zgf4m7fck4kqwffb-gsl-2.5/share/man/
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fapy6g91snawwqj8zgf4m7fck4kqwffb-gsl-2.5/lib  /nix/store/fapy6g91snawwqj8zgf4m7fck4kqwffb-gsl-2.5/bin
patching script interpreter paths in /nix/store/fapy6g91snawwqj8zgf4m7fck4kqwffb-gsl-2.5
/nix/store/fapy6g91snawwqj8zgf4m7fck4kqwffb-gsl-2.5/bin/gsl-config: interpreter directive changed from " /bin/sh" to "/nix/store/7jlpy03vrh1v74b6rnrclbqc9s40ixkg-bash-4.4-p19/bin/sh"
```
