From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kwalletcli: 3.00 -> 3.01
Date: Tue, 27 Feb 2018 05:16:31 +0000
Message-ID: <35748.c368750362@nixpkgs.nixlore.dev>
In-Reply-To: <35748@nixpkgs.nixlore.dev>
References: <35748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35748#issuecomment-368750362
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35748&attempt_id=d07329a7-1549-43d5-a97e-b4258fa4becb)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wagkianl03bvh33a56xg80366xh2hrgc-kwalletcli-3.01
shrinking /nix/store/wagkianl03bvh33a56xg80366xh2hrgc-kwalletcli-3.01/bin/kwalletcli
gzipping man pages under /nix/store/wagkianl03bvh33a56xg80366xh2hrgc-kwalletcli-3.01/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wagkianl03bvh33a56xg80366xh2hrgc-kwalletcli-3.01/bin
patching script interpreter paths in /nix/store/wagkianl03bvh33a56xg80366xh2hrgc-kwalletcli-3.01
checking for references to /build in /nix/store/wagkianl03bvh33a56xg80366xh2hrgc-kwalletcli-3.01...
postPatchMkspecs
/nix/store/wagkianl03bvh33a56xg80366xh2hrgc-kwalletcli-3.01
```
