From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix build failures with DBD-SQLite
Date: Sat, 10 Feb 2018 08:19:51 +0000
Message-ID: <34688.c364635324@nixpkgs.nixlore.dev>
In-Reply-To: <34688@nixpkgs.nixlore.dev>
References: <34688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34688#issuecomment-364635324
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34688&attempt_id=89aec445-a600-42ca-b292-3e1160fee7be)

Partial log (click to expand)
```
post-installation fixup
Moving /nix/store/c2qmg7jy4y9j0i6dgjdbl6b9zbvf84c9-perl-DBD-SQLite-1.55_07/share/man/man3 to /nix/store/6qclipiidv7f1l4iajazj4dxgdq9g3gb-perl-DBD-SQLite-1.55_07-devdoc/share/man/man3
Removing empty /nix/store/c2qmg7jy4y9j0i6dgjdbl6b9zbvf84c9-perl-DBD-SQLite-1.55_07/share/man/ and (possibly) its parents
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/c2qmg7jy4y9j0i6dgjdbl6b9zbvf84c9-perl-DBD-SQLite-1.55_07/lib
patching script interpreter paths in /nix/store/c2qmg7jy4y9j0i6dgjdbl6b9zbvf84c9-perl-DBD-SQLite-1.55_07
gzipping man pages under /nix/store/6qclipiidv7f1l4iajazj4dxgdq9g3gb-perl-DBD-SQLite-1.55_07-devdoc/share/man/
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/6qclipiidv7f1l4iajazj4dxgdq9g3gb-perl-DBD-SQLite-1.55_07-devdoc
/nix/store/c2qmg7jy4y9j0i6dgjdbl6b9zbvf84c9-perl-DBD-SQLite-1.55_07
```
