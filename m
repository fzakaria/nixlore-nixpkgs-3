From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cddlib: 0.94h -> 0.94i, add cdd_both_reps binary
Date: Sun, 29 Apr 2018 22:42:22 +0000
Message-ID: <39408.c385287638@nixpkgs.nixlore.dev>
In-Reply-To: <39408@nixpkgs.nixlore.dev>
References: <39408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39408#issuecomment-385287638
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39408&attempt_id=6831c51b-e954-40e6-a679-c10da83befac)

Attempted: cddlib, pynac, gfan, singular

Partial log (click to expand)
```
shrinking /nix/store/qbxgncaikvvpiqhm9fhh0fg8672wr1gy-singular-4.1.1p1/lib/libomalloc-0.9.6.so
shrinking /nix/store/qbxgncaikvvpiqhm9fhh0fg8672wr1gy-singular-4.1.1p1/lib/libsingular_resources-4.1.1.so
gzipping man pages under /nix/store/qbxgncaikvvpiqhm9fhh0fg8672wr1gy-singular-4.1.1p1/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qbxgncaikvvpiqhm9fhh0fg8672wr1gy-singular-4.1.1p1/lib  /nix/store/qbxgncaikvvpiqhm9fhh0fg8672wr1gy-singular-4.1.1p1/libexec  /nix/store/qbxgncaikvvpiqhm9fhh0fg8672wr1gy-singular-4.1.1p1/bin
patching script interpreter paths in /nix/store/qbxgncaikvvpiqhm9fhh0fg8672wr1gy-singular-4.1.1p1
checking for references to /build in /nix/store/qbxgncaikvvpiqhm9fhh0fg8672wr1gy-singular-4.1.1p1...
building of '/nix/store/5g6jicws77097qhi5qqp8ngpq2f544jr-singular-4.1.1p1.drv' timed out after 3600 seconds
cannot build derivation '/nix/store/5li9rpkxnlz6h5ajwyl2893jlaih0rzx-pynac-0.7.19.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5g6jicws77097qhi5qqp8ngpq2f544jr-singular-4.1.1p1.drv', '/nix/store/5li9rpkxnlz6h5ajwyl2893jlaih0rzx-pynac-0.7.19.drv' failed
```
