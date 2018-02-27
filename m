From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kpcli: 3.1 -> 3.2
Date: Tue, 27 Feb 2018 05:14:45 +0000
Message-ID: <35745.c368750104@nixpkgs.nixlore.dev>
In-Reply-To: <35745@nixpkgs.nixlore.dev>
References: <35745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35745#issuecomment-368750104
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35745&attempt_id=687b5467-0388-4125-bf36-da80c35f71b4)

Partial log (click to expand)
```
building '/nix/store/3r1wxql9payypspz5vn26g4qwhw6ic69-kpcli-3.2.drv'...
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nxbbmnh6w5cizhw8gvam2ak27wb0sm3z-kpcli-3.2
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/nxbbmnh6w5cizhw8gvam2ak27wb0sm3z-kpcli-3.2/bin
patching script interpreter paths in /nix/store/nxbbmnh6w5cizhw8gvam2ak27wb0sm3z-kpcli-3.2
/nix/store/nxbbmnh6w5cizhw8gvam2ak27wb0sm3z-kpcli-3.2/bin/.kpcli-wrapped: interpreter directive changed from "/usr/bin/perl" to "/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/nxbbmnh6w5cizhw8gvam2ak27wb0sm3z-kpcli-3.2...
/nix/store/nxbbmnh6w5cizhw8gvam2ak27wb0sm3z-kpcli-3.2
```
