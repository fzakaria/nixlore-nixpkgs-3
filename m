From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fakeroot: 1.20.2 -> 1.22
Date: Mon, 26 Feb 2018 05:23:18 +0000
Message-ID: <35640.c368393366@nixpkgs.nixlore.dev>
In-Reply-To: <35640@nixpkgs.nixlore.dev>
References: <35640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35640#issuecomment-368393366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35640&attempt_id=d1b60d76-72c0-4940-a085-9606a4bdddef)

Partial log (click to expand)
```
libtool: install: /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c faked /nix/store/yg14rjj9h1h7qpm3h2l4b21n2f0bvdj4-fakeroot-1.22/bin/faked
make[2]: Nothing to be done for 'install-data-am'.
make[2]: Leaving directory '/private/tmp/nix-build-fakeroot-1.22.drv-0/fakeroot-1.22'
make[1]: Leaving directory '/private/tmp/nix-build-fakeroot-1.22.drv-0/fakeroot-1.22'
post-installation fixup
gzipping man pages under /nix/store/yg14rjj9h1h7qpm3h2l4b21n2f0bvdj4-fakeroot-1.22/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/yg14rjj9h1h7qpm3h2l4b21n2f0bvdj4-fakeroot-1.22/lib  /nix/store/yg14rjj9h1h7qpm3h2l4b21n2f0bvdj4-fakeroot-1.22/bin
patching script interpreter paths in /nix/store/yg14rjj9h1h7qpm3h2l4b21n2f0bvdj4-fakeroot-1.22
/nix/store/yg14rjj9h1h7qpm3h2l4b21n2f0bvdj4-fakeroot-1.22
```
