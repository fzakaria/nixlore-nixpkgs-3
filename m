From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdbm: 1.14 -> 1.14.1
Date: Tue, 27 Feb 2018 02:50:59 +0000
Message-ID: <35705.c368729037@nixpkgs.nixlore.dev>
In-Reply-To: <35705@nixpkgs.nixlore.dev>
References: <35705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35705#issuecomment-368729037
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35705&attempt_id=448e771f-e2d1-459b-af0d-a0e4d87c0d2c)

Partial log (click to expand)
```
shrinking /nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbmtool
shrinking /nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbm_dump
shrinking /nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin/gdbm_load
shrinking /nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/lib/libgdbm_compat.so.4.0.0
shrinking /nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/lib/libgdbm.so.5.0.0
gzipping man pages under /nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/lib  /nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1/bin 
patching script interpreter paths in /nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1
checking for references to /tmp/nix-build-gdbm-1.14.1.drv-0 in /nix/store/ww3vkzjgsrb48822wqxp0zx8c921z2k1-gdbm-1.14.1...
```
