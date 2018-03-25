From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpointerbarrier: 17.10 -> 17.11
Date: Sun, 25 Mar 2018 06:42:30 +0000
Message-ID: <37648.c375949249@nixpkgs.nixlore.dev>
In-Reply-To: <37648@nixpkgs.nixlore.dev>
References: <37648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37648#issuecomment-375949249
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37648&attempt_id=632bb2b3-5fc4-4e60-b858-77d000c31c0e)

Attempted: xpointerbarrier

Partial log (click to expand)
```
install -m 644 man1/xpointerbarrier.1 /nix/store/h2k0dhjpm5y52vvgbx5pbl16k2hlj6vp-xpointerbarrier-17.11/share/man/man1/xpointerbarrier.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/h2k0dhjpm5y52vvgbx5pbl16k2hlj6vp-xpointerbarrier-17.11
shrinking /nix/store/h2k0dhjpm5y52vvgbx5pbl16k2hlj6vp-xpointerbarrier-17.11/bin/xpointerbarrier
gzipping man pages under /nix/store/h2k0dhjpm5y52vvgbx5pbl16k2hlj6vp-xpointerbarrier-17.11/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/h2k0dhjpm5y52vvgbx5pbl16k2hlj6vp-xpointerbarrier-17.11/bin
patching script interpreter paths in /nix/store/h2k0dhjpm5y52vvgbx5pbl16k2hlj6vp-xpointerbarrier-17.11
checking for references to /tmp/nix-build-xpointerbarrier-17.11.drv-0 in /nix/store/h2k0dhjpm5y52vvgbx5pbl16k2hlj6vp-xpointerbarrier-17.11...
/nix/store/h2k0dhjpm5y52vvgbx5pbl16k2hlj6vp-xpointerbarrier-17.11
```
