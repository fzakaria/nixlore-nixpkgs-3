From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Wed, 01 Aug 2018 14:17:09 +0000
Message-ID: <43133.c409590724@nixpkgs.nixlore.dev>
In-Reply-To: <43133@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#issuecomment-409590724
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43133&attempt_id=b77d4517-c0da-463d-b6a9-3eff1bbb2c0d)

Attempted: gsignond, libgsignon-glib

Partial log (click to expand)
```
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/gfj4rbcxlh1ymwf1gwq6gjnqvd7jz0js-libgsignon-glib-2.4.1-devdoc
checking for references to /build in /nix/store/gfj4rbcxlh1ymwf1gwq6gjnqvd7jz0js-libgsignon-glib-2.4.1-devdoc...
shrinking RPATHs of ELF executables and libraries in /nix/store/k1g7i38flmjh9kpwkl2xjmambvr2bw1l-libgsignon-glib-2.4.1-py
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k1g7i38flmjh9kpwkl2xjmambvr2bw1l-libgsignon-glib-2.4.1-py/lib
patching script interpreter paths in /nix/store/k1g7i38flmjh9kpwkl2xjmambvr2bw1l-libgsignon-glib-2.4.1-py
checking for references to /build in /nix/store/k1g7i38flmjh9kpwkl2xjmambvr2bw1l-libgsignon-glib-2.4.1-py...
/nix/store/6n082wbhayzj06w38n7v99vwrzwi53xn-gsignond-1.0.7
/nix/store/mmg2zj5c6qdpjlmw89zshp6a3qlz16qy-libgsignon-glib-2.4.1
```
