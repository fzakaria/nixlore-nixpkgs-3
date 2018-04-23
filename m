From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: Drop liblapack dependency
Date: Mon, 23 Apr 2018 20:14:04 +0000
Message-ID: <39384.c383707572@nixpkgs.nixlore.dev>
In-Reply-To: <39384@nixpkgs.nixlore.dev>
References: <39384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39384#issuecomment-383707572
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39384&attempt_id=05d29014-f7f2-45a8-9aab-8271af60d27a)

Attempted: fflas-ffpack

Partial log (click to expand)
```
 /nix/store/jy9knxp7nmw80jkf932axrs1b4p9k4hi-coreutils-8.29/bin/install -c -m 644 fflas-ffpack.pc '/nix/store/m9ymsjw251sj1920q3bkc7p0rm5821w5-fflas-ffpack-2.3.2/lib/pkgconfig'
make[2]: Leaving directory '/build/source'
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m9ymsjw251sj1920q3bkc7p0rm5821w5-fflas-ffpack-2.3.2
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m9ymsjw251sj1920q3bkc7p0rm5821w5-fflas-ffpack-2.3.2/lib  /nix/store/m9ymsjw251sj1920q3bkc7p0rm5821w5-fflas-ffpack-2.3.2/bin
patching script interpreter paths in /nix/store/m9ymsjw251sj1920q3bkc7p0rm5821w5-fflas-ffpack-2.3.2
/nix/store/m9ymsjw251sj1920q3bkc7p0rm5821w5-fflas-ffpack-2.3.2/bin/fflas-ffpack-config: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/m9ymsjw251sj1920q3bkc7p0rm5821w5-fflas-ffpack-2.3.2...
```
