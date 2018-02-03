From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_poppler:_0.56.0_=E2=86=92_0.62.0?=
Date: Sat, 03 Feb 2018 15:00:50 +0000
Message-ID: <34541.c362818681@nixpkgs.nixlore.dev>
In-Reply-To: <34541@nixpkgs.nixlore.dev>
References: <34541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34541#issuecomment-362818681
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34541&attempt_id=none)

Partial log (click to expand)
```
shrinking /nix/store/cr2i25qw5369nf613rkryxhyr6y98swd-poppler-qt4-0.61.1/lib/libpoppler-glib.so.8.9.0
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cr2i25qw5369nf613rkryxhyr6y98swd-poppler-qt4-0.61.1/lib 
patching script interpreter paths in /nix/store/cr2i25qw5369nf613rkryxhyr6y98swd-poppler-qt4-0.61.1
checking for references to /tmp/nix-build-poppler-qt4-0.61.1.drv-0 in /nix/store/cr2i25qw5369nf613rkryxhyr6y98swd-poppler-qt4-0.61.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/7i4c2v5dwyh1hhjjh0f7ars57jfsv6ri-poppler-qt4-0.61.1-dev
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/7i4c2v5dwyh1hhjjh0f7ars57jfsv6ri-poppler-qt4-0.61.1-dev/lib 
patching script interpreter paths in /nix/store/7i4c2v5dwyh1hhjjh0f7ars57jfsv6ri-poppler-qt4-0.61.1-dev
checking for references to /tmp/nix-build-poppler-qt4-0.61.1.drv-0 in /nix/store/7i4c2v5dwyh1hhjjh0f7ars57jfsv6ri-poppler-qt4-0.61.1-dev...
```
