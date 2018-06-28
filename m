From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Sage on nixos
Date: Thu, 28 Jun 2018 21:36:21 +0000
Message-ID: <39981.c401181004@nixpkgs.nixlore.dev>
In-Reply-To: <39981@nixpkgs.nixlore.dev>
References: <39981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39981#issuecomment-401181004
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39981&attempt_id=d8bdd970-9467-4610-ab29-6959e15c9287)

Attempted: sage.lib

Partial log (click to expand)
```
shrinking /nix/store/lw4qb9dam1gw6vhls6c2nbl9yfch0vmg-linbox-1.5.2/lib/liblinboxsage.so.0.0.0
shrinking /nix/store/lw4qb9dam1gw6vhls6c2nbl9yfch0vmg-linbox-1.5.2/lib/liblinbox.so.0.0.0
gzipping man pages under /nix/store/lw4qb9dam1gw6vhls6c2nbl9yfch0vmg-linbox-1.5.2/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lw4qb9dam1gw6vhls6c2nbl9yfch0vmg-linbox-1.5.2/lib  /nix/store/lw4qb9dam1gw6vhls6c2nbl9yfch0vmg-linbox-1.5.2/bin
patching script interpreter paths in /nix/store/lw4qb9dam1gw6vhls6c2nbl9yfch0vmg-linbox-1.5.2
/nix/store/lw4qb9dam1gw6vhls6c2nbl9yfch0vmg-linbox-1.5.2/bin/linbox-config: interpreter directive changed from " /bin/bash" to "/nix/store/p0vy17dp9jk2mvqsxsqnb14s3797lay7-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/lw4qb9dam1gw6vhls6c2nbl9yfch0vmg-linbox-1.5.2...
cannot build derivation '/nix/store/3x6255f7545yx5djh0bzq7x5cxld8b1n-python2.7-sagelib-8.2.drv': 3 dependencies couldn't be built
error: build of '/nix/store/3x6255f7545yx5djh0bzq7x5cxld8b1n-python2.7-sagelib-8.2.drv' failed
```
