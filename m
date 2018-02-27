From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libisoburn: 1.4.4 -> 1.4.8
Date: Tue, 27 Feb 2018 05:41:09 +0000
Message-ID: <35774.c368754143@nixpkgs.nixlore.dev>
In-Reply-To: <35774@nixpkgs.nixlore.dev>
References: <35774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35774#issuecomment-368754143
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35774&attempt_id=f7465160-6f1c-4ebb-b073-65629bffaf33)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/wc2w6q8w8gi75p7gxak8im6bqvx4m0iv-libisoburn-1.4.8
shrinking /nix/store/wc2w6q8w8gi75p7gxak8im6bqvx4m0iv-libisoburn-1.4.8/bin/xorriso
shrinking /nix/store/wc2w6q8w8gi75p7gxak8im6bqvx4m0iv-libisoburn-1.4.8/lib/libisoburn.so.1.105.0
gzipping man pages under /nix/store/wc2w6q8w8gi75p7gxak8im6bqvx4m0iv-libisoburn-1.4.8/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/wc2w6q8w8gi75p7gxak8im6bqvx4m0iv-libisoburn-1.4.8/lib  /nix/store/wc2w6q8w8gi75p7gxak8im6bqvx4m0iv-libisoburn-1.4.8/bin
patching script interpreter paths in /nix/store/wc2w6q8w8gi75p7gxak8im6bqvx4m0iv-libisoburn-1.4.8
checking for references to /build in /nix/store/wc2w6q8w8gi75p7gxak8im6bqvx4m0iv-libisoburn-1.4.8...
/nix/store/wc2w6q8w8gi75p7gxak8im6bqvx4m0iv-libisoburn-1.4.8
```
