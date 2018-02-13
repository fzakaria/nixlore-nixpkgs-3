From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smenu: 0.9.10 -> 0.9.11
Date: Tue, 13 Feb 2018 22:49:09 +0000
Message-ID: <34920.c365432116@nixpkgs.nixlore.dev>
In-Reply-To: <34920@nixpkgs.nixlore.dev>
References: <34920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34920#issuecomment-365432116
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34920&attempt_id=ba761d3b-4a80-4a3e-882e-d51abf108fcd)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/1q330i5wr2p2hdzv287ycrkbblrh1qbm-smenu-v0.9.11
shrinking /nix/store/1q330i5wr2p2hdzv287ycrkbblrh1qbm-smenu-v0.9.11/bin/smenu
gzipping man pages under /nix/store/1q330i5wr2p2hdzv287ycrkbblrh1qbm-smenu-v0.9.11/share/man/
strip is /nix/store/xmpjypwjmp2qi1chs5kr0hacnh161ls4-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/1q330i5wr2p2hdzv287ycrkbblrh1qbm-smenu-v0.9.11/bin
patching script interpreter paths in /nix/store/1q330i5wr2p2hdzv287ycrkbblrh1qbm-smenu-v0.9.11
checking for references to /build in /nix/store/1q330i5wr2p2hdzv287ycrkbblrh1qbm-smenu-v0.9.11...
/nix/store/1q330i5wr2p2hdzv287ycrkbblrh1qbm-smenu-v0.9.11
```
