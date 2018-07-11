From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: backport fix
Date: Wed, 11 Jul 2018 20:53:47 +0000
Message-ID: <43234.c404305818@nixpkgs.nixlore.dev>
In-Reply-To: <43234@nixpkgs.nixlore.dev>
References: <43234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43234#issuecomment-404305818
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43234&attempt_id=7c83fa62-65e0-4114-ba59-21f7e668553c)

Attempted: openblas

Partial log (click to expand)
```
 /nix/store/4q1c84f1ynfvsd85a932375sg0jc89v8-bootstrap-tools/bin/mkdir -p '/nix/store/z4zhfjld8lpsb4abrf7xlymc43kybhb7-patchutils-0.3.3/share/man/man1'
 /nix/store/4q1c84f1ynfvsd85a932375sg0jc89v8-bootstrap-tools/bin/install -c -m 644 doc/interdiff.1 doc/filterdiff.1 doc/fixcvsdiff.1 doc/rediff.1 doc/editdiff.1 doc/combinediff.1 doc/lsdiff.1 doc/splitdiff.1 doc/grepdiff.1 doc/recountdiff.1 doc/unwrapdiff.1 doc/dehtmldiff.1 doc/flipdiff.1 doc/espdiff.1 '/nix/store/z4zhfjld8lpsb4abrf7xlymc43kybhb7-patchutils-0.3.3/share/man/man1'
make[1]: Leaving directory '/private/tmp/nix-build-patchutils-0.3.3.drv-0/patchutils-0.3.3'
post-installation fixup
gzipping man pages under /nix/store/z4zhfjld8lpsb4abrf7xlymc43kybhb7-patchutils-0.3.3/share/man/
strip is /nix/store/4q1c84f1ynfvsd85a932375sg0jc89v8-bootstrap-tools/bin/strip
stripping (with command strip and flags -S) in /nix/store/z4zhfjld8lpsb4abrf7xlymc43kybhb7-patchutils-0.3.3/bin
cannot build derivation '/nix/store/fg6c76l48y9wyyg166k4ncjix1drwxd6-5f2a3c05cd0e3872be3c5686b9da6b627658eeb7.patch.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/wvlra9780w9sjxyx3hjxbhqr2vqbsrjx-openblas-0.3.1.drv': 8 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/wvlra9780w9sjxyx3hjxbhqr2vqbsrjx-openblas-0.3.1.drv' failed
```
