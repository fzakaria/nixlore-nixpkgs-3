From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] luaposix: 33.4.0 -> 34.0.4, add dependencies
Date: Fri, 09 Mar 2018 10:43:14 +0000
Message-ID: <35581.c371778228@nixpkgs.nixlore.dev>
In-Reply-To: <35581@nixpkgs.nixlore.dev>
References: <35581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35581#issuecomment-371778228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35581&attempt_id=0eabde9d-ab4e-4af9-b29d-4d2489709967)

Partial log (click to expand)
```
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/m5c1w5ad9c63gjzwaic872r9k21cvbpi-lua5.1-posix-34.0.4/lib
patching script interpreter paths in /nix/store/m5c1w5ad9c63gjzwaic872r9k21cvbpi-lua5.1-posix-34.0.4
checking for references to /build in /nix/store/m5c1w5ad9c63gjzwaic872r9k21cvbpi-lua5.1-posix-34.0.4...
/nix/store/449hlr2dvfx6w1h03sv7d3dh75cqyvvj-lua5.1-bit32-5.3.0
/nix/store/prm4cw20ws37lva552vdpyfg0vzy2csp-lua5.2-bit32-5.3.0
/nix/store/88cqwby314mk7ifwkr987f4c6s21ipap-lua5.1-bit32-5.3.0
/nix/store/m5c1w5ad9c63gjzwaic872r9k21cvbpi-lua5.1-posix-34.0.4
/nix/store/hvpfafbwx3kji8yrpsl8hn5p2fvh17vi-lua5.2-posix-34.0.4
/nix/store/4y2v13hs1918p1cpnahk9bdmsyl6zy14-lua5.1-posix-34.0.4
```
