From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fedpkg: remove unneeded patch
Date: Thu, 29 Nov 2018 13:50:12 +0000
Message-ID: <51229.c442840010@nixpkgs.nixlore.dev>
In-Reply-To: <51229@nixpkgs.nixlore.dev>
References: <51229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51229#issuecomment-442840010
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51229&attempt_id=62e93d47-23a8-455a-92da-5b615b18b40f)

Attempted: python2.pkgs.fedpkg

The following builds were skipped because they don't evaluate on aarch64-linux: python3.pkgs.fedpkg

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sy1gpmjq3apymrvraz42a29rpy9n46hm-python2.7-fedpkg-1.29
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sy1gpmjq3apymrvraz42a29rpy9n46hm-python2.7-fedpkg-1.29/lib  /nix/store/sy1gpmjq3apymrvraz42a29rpy9n46hm-python2.7-fedpkg-1.29/bin
patching script interpreter paths in /nix/store/sy1gpmjq3apymrvraz42a29rpy9n46hm-python2.7-fedpkg-1.29
checking for references to /build in /nix/store/sy1gpmjq3apymrvraz42a29rpy9n46hm-python2.7-fedpkg-1.29...
wrapping `/nix/store/sy1gpmjq3apymrvraz42a29rpy9n46hm-python2.7-fedpkg-1.29/bin/fedpkg'...
wrapping `/nix/store/sy1gpmjq3apymrvraz42a29rpy9n46hm-python2.7-fedpkg-1.29/bin/fedpkg-stage'...
warning: SQLite database '/nix/var/nix/db/db.sqlite' is busy
/nix/store/sy1gpmjq3apymrvraz42a29rpy9n46hm-python2.7-fedpkg-1.29
```
