From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlcipher: 3.4.0 -> 3.4.2
Date: Wed, 28 Feb 2018 04:20:53 +0000
Message-ID: <36031.c369116908@nixpkgs.nixlore.dev>
In-Reply-To: <36031@nixpkgs.nixlore.dev>
References: <36031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36031#issuecomment-369116908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36031&attempt_id=a1aa333d-16a3-420f-9a62-41ba0efd7dbf)

Partial log (click to expand)
```
/nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -d /nix/store/x9cv4d1slm364rxqfmz42cxc2pwfhpp5-sqlcipher-3.4.2/include/sqlcipher
/nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 0644 sqlite3.h /nix/store/x9cv4d1slm364rxqfmz42cxc2pwfhpp5-sqlcipher-3.4.2/include/sqlcipher
/nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 0644 /private/tmp/nix-build-sqlcipher-3.4.2.drv-0/source/src/sqlite3ext.h /nix/store/x9cv4d1slm364rxqfmz42cxc2pwfhpp5-sqlcipher-3.4.2/include/sqlcipher
/nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -d /nix/store/x9cv4d1slm364rxqfmz42cxc2pwfhpp5-sqlcipher-3.4.2/lib/pkgconfig
/nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 0644 sqlcipher.pc /nix/store/x9cv4d1slm364rxqfmz42cxc2pwfhpp5-sqlcipher-3.4.2/lib/pkgconfig
post-installation fixup
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/x9cv4d1slm364rxqfmz42cxc2pwfhpp5-sqlcipher-3.4.2/lib  /nix/store/x9cv4d1slm364rxqfmz42cxc2pwfhpp5-sqlcipher-3.4.2/bin
patching script interpreter paths in /nix/store/x9cv4d1slm364rxqfmz42cxc2pwfhpp5-sqlcipher-3.4.2
/nix/store/x9cv4d1slm364rxqfmz42cxc2pwfhpp5-sqlcipher-3.4.2
```
