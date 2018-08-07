From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Support building putty for windows
Date: Tue, 07 Aug 2018 19:23:50 +0000
Message-ID: <44632.c411172413@nixpkgs.nixlore.dev>
In-Reply-To: <44632@nixpkgs.nixlore.dev>
References: <44632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44632#issuecomment-411172413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44632&attempt_id=44c91a71-26ac-4267-acab-c8e22547b2fd)

Attempted: pkgsCross.mingw32.putty

Partial log (click to expand)
```
        testbn.o tree234.o version.o winmisc.o -ladvapi32 -lcomdlg32 \
        -lgdi32 -limm32 -lole32 -lshell32 -luser32
installing
post-installation fixup
DLLPATH='/nix/store/wfx38d4hrd4ppvnlhcaic7gkcksrkz2n-putty-0.70-i686-pc-mingw32/bin:/nix/store/zragjx1apgldmjsdlgpnmlwf1gx4pl88-autoconf-2.69/bin:/nix/store/b0yfwr97y5wqjy2jgqnq3m1k5y9bnv8q-automake-1.16.1/bin:/nix/store/jlz6dlir0511b7b03qqxlpr0q4ckq1cb-halibut-1.2/bin:/nix/store/2bfd9m1f0nz0b212mcqdl8wkgh9f2r8r-libtool-2.4.6/bin:/nix/store/kgj704l1wn273rm5dhbks8b0s7z9a14g-gnum4-1.4.18/bin:/nix/store/r6x03hk2mssx2jbi0zpaazbv02q3hprw-perl-5.24.4/bin:/nix/store/ddzivgm83cycm2dmhra96fldb4283zm6-pkg-config-0.29.2/bin:/nix/store/v036cazv7vcks527p8vsz5pbqbic8k46-i686-pc-mingw32-stage-final-gcc-debug-wrapper-7.3.0/bin:/nix/store/kq2bm4hfvpahkqkmxglh0zlagk1j92nl-i686-pc-mingw32-stage-final-gcc-debug-7.3.0/bin:/nix/store/gv40kn2pfzwmqzwlinl18qr3464xs83m-coreutils-8.29/bin:/nix/store/3xdifq8hr5slais66ccjmb86d1b8h9j1-i686-pc-mingw32-binutils-wrapper-2.30/bin:/nix/store/dh4v81hy3y6lqx0xalgnf0m908gickfy-i686-pc-mingw32-binutils-2.30/bin:/nix/store/gv40kn2pfzwmqzwlinl18qr3464xs83m-coreutils-8.29/bin:/nix/store/gv40kn2pfzwmqzwlinl18qr3464xs83m-coreutils-8.29/bin:/nix/store/az3761vhgy54q4vj96dcjpy2va07gl51-findutils-4.6.0/bin:/nix/store/6lvphcv88qh040pwxpsg691a38172paj-diffutils-3.6/bin:/nix/store/fx35p5m5cwrphmlfynwgr238rm751v7y-gnused-4.5/bin:/nix/store/6y9axzzq6mgp0y9l9amrxcnzhrgl4aps-gnugrep-3.1/bin:/nix/store/rlwfsqqqhpqcnpm7bs7gr3mszzwjdw26-gawk-4.2.1/bin:/nix/store/1jh65gr9qp6fsdlgrmsjlhgmmfw0s5zi-gnutar-1.30/bin:/nix/store/73ar0h0bjinvi94njf2kdxbmm4pjc804-gzip-1.9/bin:/nix/store/a4qx380vqqpcxays528ji6qmq36lj9qx-bzip2-1.0.6.0.1-bin/bin:/nix/store/6jbc3m2n4dnb72a6igixw5qs11f1hjz1-gnumake-4.2.1/bin:/nix/store/qb76s7s3p6pnsi7082sjfc7rb64f3s6a-bash-4.4-p23/bin:/nix/store/kfx43w09h4pvz1wlcvnq7gls3hxz6ng5-patch-2.7.6/bin:/nix/store/08r9c6vcpy0mis8a5bp0h4xbja6r1fd9-xz-5.2.4-bin/bin'
Created 0 DLL link(s) in /nix/store/wfx38d4hrd4ppvnlhcaic7gkcksrkz2n-putty-0.70-i686-pc-mingw32/bin
i686-pc-mingw32-strip is /nix/store/dh4v81hy3y6lqx0xalgnf0m908gickfy-i686-pc-mingw32-binutils-2.30/bin/i686-pc-mingw32-strip
stripping (with command i686-pc-mingw32-strip and flags -S) in /nix/store/wfx38d4hrd4ppvnlhcaic7gkcksrkz2n-putty-0.70-i686-pc-mingw32/bin
patching script interpreter paths in /nix/store/wfx38d4hrd4ppvnlhcaic7gkcksrkz2n-putty-0.70-i686-pc-mingw32
/nix/store/wfx38d4hrd4ppvnlhcaic7gkcksrkz2n-putty-0.70-i686-pc-mingw32
```
