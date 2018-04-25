From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flashrom: fix build with gcc7
Date: Wed, 25 Apr 2018 03:01:23 +0000
Message-ID: <39462.c384146272@nixpkgs.nixlore.dev>
In-Reply-To: <39462@nixpkgs.nixlore.dev>
References: <39462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39462#issuecomment-384146272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39462&attempt_id=4f274383-dec7-48c5-aa38-67c078583d25)

Attempted: flashrom

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rx8cy1yvqy2db00hy2cfcwqkvq3lnxp3-flashrom-1.0
shrinking /nix/store/rx8cy1yvqy2db00hy2cfcwqkvq3lnxp3-flashrom-1.0/sbin/flashrom
gzipping man pages under /nix/store/rx8cy1yvqy2db00hy2cfcwqkvq3lnxp3-flashrom-1.0/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rx8cy1yvqy2db00hy2cfcwqkvq3lnxp3-flashrom-1.0/sbin
patching script interpreter paths in /nix/store/rx8cy1yvqy2db00hy2cfcwqkvq3lnxp3-flashrom-1.0
checking for references to /build in /nix/store/rx8cy1yvqy2db00hy2cfcwqkvq3lnxp3-flashrom-1.0...
moving /nix/store/rx8cy1yvqy2db00hy2cfcwqkvq3lnxp3-flashrom-1.0/sbin/* to /nix/store/rx8cy1yvqy2db00hy2cfcwqkvq3lnxp3-flashrom-1.0/bin
/nix/store/rx8cy1yvqy2db00hy2cfcwqkvq3lnxp3-flashrom-1.0
```
