From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Support building putty for windows
Date: Tue, 07 Aug 2018 19:13:54 +0000
Message-ID: <44632.c411169548@nixpkgs.nixlore.dev>
In-Reply-To: <44632@nixpkgs.nixlore.dev>
References: <44632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44632#issuecomment-411169548
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44632&attempt_id=7dc68624-5ee5-4895-b26b-2c8d495ba7e8)

Attempted: pkgsCross.mingw32.putty

Partial log (click to expand)
```
        -lshell32 -luser32
installing
post-installation fixup
DLLPATH='/nix/store/15lkdn4wc30yp0qi7p9zakr5cfcr2i5c-putty-0.70-i686-pc-mingw32/bin:/nix/store/bz5izin8r8h72r3p1vbrgfq90pw9dh67-autoconf-2.69/bin:/nix/store/m6idwq9ysc3fv0y1chrcniwz71ygi5b4-automake-1.16.1/bin:/nix/store/knsignig3d67ylsfy617bnjq36dshhri-halibut-1.2/bin:/nix/store/jri0qzh5f41my6sda8vpj2brn37pjnza-libtool-2.4.6/bin:/nix/store/3175j1w4q33kqkf9x0scg9ixndcgfrcb-gnum4-1.4.18/bin:/nix/store/k15ac8wk8h7r30y6g6z5j6rahc28aanm-perl-5.24.4/bin:/nix/store/9nb3k75y84q4lgjzw52k1sh1i34i7q8j-pkg-config-0.29.2/bin:/nix/store/0gahyl2dnjja8648z17jxf47wlb7vsky-patchelf-0.9/bin:/nix/store/a05f8621chsd3h860v8vfyy0g0wgzy7p-paxctl-0.9/bin:/nix/store/jhs9y3f0gkb11afjpza6a5ppd2h6f06w-i686-pc-mingw32-stage-final-gcc-debug-wrapper-7.3.0/bin:/nix/store/pv9zjzci2jafw36cdb0qml8wsi5hnr2i-i686-pc-mingw32-stage-final-gcc-debug-7.3.0/bin:/nix/store/ssr9dhrp11h4lnr35p05bbqc1ln5004d-coreutils-8.29/bin:/nix/store/ws9x9zlnc52y5qr32rxj6lg7wsywyngf-i686-pc-mingw32-binutils-wrapper-2.30/bin:/nix/store/b3fyjpwhqgpjphcn8dw4v2mzh918glxk-i686-pc-mingw32-binutils-2.30/bin:/nix/store/ssr9dhrp11h4lnr35p05bbqc1ln5004d-coreutils-8.29/bin:/nix/store/ssr9dhrp11h4lnr35p05bbqc1ln5004d-coreutils-8.29/bin:/nix/store/7dvq2phf5520wgn2xqq0hbpq2d5iq82d-findutils-4.6.0/bin:/nix/store/i3vi6bipksggp3y11jf8chv99ac174r5-diffutils-3.6/bin:/nix/store/ms0hpa5af9pgjvkjlac5j07xbs09ssb3-gnused-4.5/bin:/nix/store/hnrdvnnzhrppcxqg14bifnnyy4qy94bf-gnugrep-3.1/bin:/nix/store/khp93ad2sbls28z397kx2k4k7lb786ph-gawk-4.2.1/bin:/nix/store/gncd1vwkz1l16qnvdr09cdvphr5agcz8-gnutar-1.30/bin:/nix/store/m90kmkphajn8pns6a7ypgj284jn6nlwg-gzip-1.9/bin:/nix/store/nm3avgd0n7ipk2xc5s0x5352nylsbhjb-bzip2-1.0.6.0.1-bin/bin:/nix/store/34x9zwhm2c4s1n8rklsgxc878czxnf26-gnumake-4.2.1/bin:/nix/store/6vqgi9d49smsbr2qxra52yhipg0yxf9f-bash-4.4-p23/bin:/nix/store/zr5252g93sb8yjhc7l67x9ggsarx4cma-patch-2.7.6/bin:/nix/store/p4n73z8l1hyyyybsycwbrdry55xlhxvd-xz-5.2.4-bin/bin'
Created 0 DLL link(s) in /nix/store/15lkdn4wc30yp0qi7p9zakr5cfcr2i5c-putty-0.70-i686-pc-mingw32/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/15lkdn4wc30yp0qi7p9zakr5cfcr2i5c-putty-0.70-i686-pc-mingw32
i686-pc-mingw32-strip is /nix/store/b3fyjpwhqgpjphcn8dw4v2mzh918glxk-i686-pc-mingw32-binutils-2.30/bin/i686-pc-mingw32-strip
stripping (with command i686-pc-mingw32-strip and flags -S) in /nix/store/15lkdn4wc30yp0qi7p9zakr5cfcr2i5c-putty-0.70-i686-pc-mingw32/bin
patching script interpreter paths in /nix/store/15lkdn4wc30yp0qi7p9zakr5cfcr2i5c-putty-0.70-i686-pc-mingw32
/nix/store/15lkdn4wc30yp0qi7p9zakr5cfcr2i5c-putty-0.70-i686-pc-mingw32
```
