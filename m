From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: fix build with gcc7
Date: Wed, 25 Apr 2018 04:38:49 +0000
Message-ID: <39462.c384158494@nixpkgs.nixlore.dev>
In-Reply-To: <39462@nixpkgs.nixlore.dev>
References: <39462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39462#issuecomment-384158494
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39462&attempt_id=ce44fdc3-ffb4-41d1-8441-1d765ebd9c9d)

Attempted: flashrom

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kn015g7zlz12v7bybrg51jqhbp8qbqpg-flashrom-1.0
shrinking /nix/store/kn015g7zlz12v7bybrg51jqhbp8qbqpg-flashrom-1.0/sbin/flashrom
gzipping man pages under /nix/store/kn015g7zlz12v7bybrg51jqhbp8qbqpg-flashrom-1.0/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kn015g7zlz12v7bybrg51jqhbp8qbqpg-flashrom-1.0/sbin
patching script interpreter paths in /nix/store/kn015g7zlz12v7bybrg51jqhbp8qbqpg-flashrom-1.0
checking for references to /build in /nix/store/kn015g7zlz12v7bybrg51jqhbp8qbqpg-flashrom-1.0...
moving /nix/store/kn015g7zlz12v7bybrg51jqhbp8qbqpg-flashrom-1.0/sbin/* to /nix/store/kn015g7zlz12v7bybrg51jqhbp8qbqpg-flashrom-1.0/bin
/nix/store/kn015g7zlz12v7bybrg51jqhbp8qbqpg-flashrom-1.0
```
