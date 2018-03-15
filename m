From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redir: 3.1 -> 3.2
Date: Thu, 15 Mar 2018 10:48:46 +0000
Message-ID: <37089.c373335293@nixpkgs.nixlore.dev>
In-Reply-To: <37089@nixpkgs.nixlore.dev>
References: <37089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37089#issuecomment-373335293
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37089&attempt_id=8e0e8c34-2bb0-4509-b78a-688082ef93fb)

Attempted: redir

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mdbmc4rszg5azvlx81hgf7vwl7pmsrrm-redir-3.2
shrinking /nix/store/mdbmc4rszg5azvlx81hgf7vwl7pmsrrm-redir-3.2/bin/redir
gzipping man pages under /nix/store/mdbmc4rszg5azvlx81hgf7vwl7pmsrrm-redir-3.2/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/mdbmc4rszg5azvlx81hgf7vwl7pmsrrm-redir-3.2/bin
patching script interpreter paths in /nix/store/mdbmc4rszg5azvlx81hgf7vwl7pmsrrm-redir-3.2
checking for references to /build in /nix/store/mdbmc4rszg5azvlx81hgf7vwl7pmsrrm-redir-3.2...
/nix/store/mdbmc4rszg5azvlx81hgf7vwl7pmsrrm-redir-3.2
```
