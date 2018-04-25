From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: fix build with gcc7
Date: Wed, 25 Apr 2018 04:38:19 +0000
Message-ID: <39462.c384158433@nixpkgs.nixlore.dev>
In-Reply-To: <39462@nixpkgs.nixlore.dev>
References: <39462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39462#issuecomment-384158433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39462&attempt_id=e7855ad7-e69e-4f44-bf4b-e13f689b3633)

Attempted: flashrom

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/szw21swcxwaaqm7wdjayb72sa4zqfmqf-flashrom-1.0
shrinking /nix/store/szw21swcxwaaqm7wdjayb72sa4zqfmqf-flashrom-1.0/sbin/flashrom
gzipping man pages under /nix/store/szw21swcxwaaqm7wdjayb72sa4zqfmqf-flashrom-1.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/szw21swcxwaaqm7wdjayb72sa4zqfmqf-flashrom-1.0/sbin
patching script interpreter paths in /nix/store/szw21swcxwaaqm7wdjayb72sa4zqfmqf-flashrom-1.0
checking for references to /build in /nix/store/szw21swcxwaaqm7wdjayb72sa4zqfmqf-flashrom-1.0...
moving /nix/store/szw21swcxwaaqm7wdjayb72sa4zqfmqf-flashrom-1.0/sbin/* to /nix/store/szw21swcxwaaqm7wdjayb72sa4zqfmqf-flashrom-1.0/bin
/nix/store/szw21swcxwaaqm7wdjayb72sa4zqfmqf-flashrom-1.0
```
