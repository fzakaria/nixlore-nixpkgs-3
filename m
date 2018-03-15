From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocksndiamonds: 4.0.1.1 -> 4.0.1.3
Date: Thu, 15 Mar 2018 12:09:38 +0000
Message-ID: <37095.c373354888@nixpkgs.nixlore.dev>
In-Reply-To: <37095@nixpkgs.nixlore.dev>
References: <37095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37095#issuecomment-373354888
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37095&attempt_id=8bfa853b-f096-496c-b2e0-aa40cfd61c4f)

Attempted: rocksndiamonds

Partial log (click to expand)
```
make[1]: Leaving directory '/build/rocksndiamonds-4.0.1.3/src'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9vd57pqfmk1y1d52ibb488l42ppgbj89-rocksndiamonds-4.0.1.3
shrinking /nix/store/9vd57pqfmk1y1d52ibb488l42ppgbj89-rocksndiamonds-4.0.1.3/bin/rocksndiamonds
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9vd57pqfmk1y1d52ibb488l42ppgbj89-rocksndiamonds-4.0.1.3/bin
patching script interpreter paths in /nix/store/9vd57pqfmk1y1d52ibb488l42ppgbj89-rocksndiamonds-4.0.1.3
checking for references to /build in /nix/store/9vd57pqfmk1y1d52ibb488l42ppgbj89-rocksndiamonds-4.0.1.3...
/nix/store/9vd57pqfmk1y1d52ibb488l42ppgbj89-rocksndiamonds-4.0.1.3
```
