From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: backport fix
Date: Wed, 11 Jul 2018 21:38:10 +0000
Message-ID: <43234.c404318799@nixpkgs.nixlore.dev>
In-Reply-To: <43234@nixpkgs.nixlore.dev>
References: <43234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43234#issuecomment-404318799
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43234&attempt_id=3b058840-2e7b-4752-a971-c4adb5d09009)

Attempted: openblas

Partial log (click to expand)
```
Install OK!
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/07x2brmqgx2ypak9i591w46lxlxdiz7n-openblas-0.3.1
shrinking /nix/store/07x2brmqgx2ypak9i591w46lxlxdiz7n-openblas-0.3.1/lib/libopenblas_armv8p-r0.3.1.so
strip is /nix/store/h0nc84ybvb8g724fwysvcghh1675wjli-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/07x2brmqgx2ypak9i591w46lxlxdiz7n-openblas-0.3.1/lib  /nix/store/07x2brmqgx2ypak9i591w46lxlxdiz7n-openblas-0.3.1/bin
patching script interpreter paths in /nix/store/07x2brmqgx2ypak9i591w46lxlxdiz7n-openblas-0.3.1
checking for references to /build in /nix/store/07x2brmqgx2ypak9i591w46lxlxdiz7n-openblas-0.3.1...
/nix/store/07x2brmqgx2ypak9i591w46lxlxdiz7n-openblas-0.3.1
```
