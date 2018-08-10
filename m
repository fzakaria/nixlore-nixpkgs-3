From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: avoid a warning on Darwin
Date: Fri, 10 Aug 2018 16:01:24 +0000
Message-ID: <44875.c412127971@nixpkgs.nixlore.dev>
In-Reply-To: <44875@nixpkgs.nixlore.dev>
References: <44875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44875#issuecomment-412127971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44875&attempt_id=6380d387-cc55-4ac9-ba32-dc93f90f53b5)

Attempted: gdbm

Partial log (click to expand)
```
make[2]: Nothing to be done for 'install-exec-am'.
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-gdbm-1.17.drv-0/gdbm-1.17'
make[1]: Leaving directory '/private/tmp/nix-build-gdbm-1.17.drv-0/gdbm-1.17'
post-installation fixup
gzipping man pages under /nix/store/a3d984scqiwpcjccjbxnvzs3jhmx7vfm-gdbm-1.17/share/man/
strip is /nix/store/bg39mxc401qqxgjasxfgardi6xl2ikmc-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/a3d984scqiwpcjccjbxnvzs3jhmx7vfm-gdbm-1.17/lib  /nix/store/a3d984scqiwpcjccjbxnvzs3jhmx7vfm-gdbm-1.17/bin
patching script interpreter paths in /nix/store/a3d984scqiwpcjccjbxnvzs3jhmx7vfm-gdbm-1.17
/nix/store/a3d984scqiwpcjccjbxnvzs3jhmx7vfm-gdbm-1.17
```
