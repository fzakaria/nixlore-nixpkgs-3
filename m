From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg_repack: 1.4.2 -> 1.4.3
Date: Wed, 23 May 2018 04:19:00 +0000
Message-ID: <40960.c391215305@nixpkgs.nixlore.dev>
In-Reply-To: <40960@nixpkgs.nixlore.dev>
References: <40960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40960#issuecomment-391215305
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40960&attempt_id=a91599b2-1b80-45ec-bc2e-112134e04486)

Attempted: pg_repack

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ri6q747njvrfcbcv1i5ighixwmhs0b2y-pg_repack-1.4.3
shrinking /nix/store/ri6q747njvrfcbcv1i5ighixwmhs0b2y-pg_repack-1.4.3/lib/pg_repack.so
shrinking /nix/store/ri6q747njvrfcbcv1i5ighixwmhs0b2y-pg_repack-1.4.3/bin/pg_repack
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ri6q747njvrfcbcv1i5ighixwmhs0b2y-pg_repack-1.4.3/lib  /nix/store/ri6q747njvrfcbcv1i5ighixwmhs0b2y-pg_repack-1.4.3/bin
patching script interpreter paths in /nix/store/ri6q747njvrfcbcv1i5ighixwmhs0b2y-pg_repack-1.4.3
checking for references to /build in /nix/store/ri6q747njvrfcbcv1i5ighixwmhs0b2y-pg_repack-1.4.3...
/nix/store/ri6q747njvrfcbcv1i5ighixwmhs0b2y-pg_repack-1.4.3
```
