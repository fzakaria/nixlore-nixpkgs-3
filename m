From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtermkey: 0.19 -> 0.20
Date: Tue, 27 Feb 2018 06:08:13 +0000
Message-ID: <35808.c368758438@nixpkgs.nixlore.dev>
In-Reply-To: <35808@nixpkgs.nixlore.dev>
References: <35808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35808#issuecomment-368758438
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35808&attempt_id=caf3a251-b972-4233-8e1f-8e82aa9bdbaf)

Partial log (click to expand)
```
libtool --quiet --mode=finish /nix/store/yxzn26hdqmc67ngmvnh0bdk9h31qapdz-libtermkey-0.20/lib
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/yxzn26hdqmc67ngmvnh0bdk9h31qapdz-libtermkey-0.20
shrinking /nix/store/yxzn26hdqmc67ngmvnh0bdk9h31qapdz-libtermkey-0.20/lib/libtermkey.so.1.14.0
gzipping man pages under /nix/store/yxzn26hdqmc67ngmvnh0bdk9h31qapdz-libtermkey-0.20/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/yxzn26hdqmc67ngmvnh0bdk9h31qapdz-libtermkey-0.20/lib
patching script interpreter paths in /nix/store/yxzn26hdqmc67ngmvnh0bdk9h31qapdz-libtermkey-0.20
checking for references to /build in /nix/store/yxzn26hdqmc67ngmvnh0bdk9h31qapdz-libtermkey-0.20...
/nix/store/yxzn26hdqmc67ngmvnh0bdk9h31qapdz-libtermkey-0.20
```
