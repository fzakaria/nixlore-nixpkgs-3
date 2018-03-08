From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bftpd: 4.4 -> 4.8
Date: Thu, 08 Mar 2018 02:16:51 +0000
Message-ID: <36472.c371355312@nixpkgs.nixlore.dev>
In-Reply-To: <36472@nixpkgs.nixlore.dev>
References: <36472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36472#issuecomment-371355312
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36472&attempt_id=f592babc-7ae2-4928-bc5c-45a18e3d5a79)

Partial log (click to expand)
```
moving /nix/store/jby8m0n4b5hm3jsfrabsi0ixw92cfhwa-bftpd-4.8/man to /nix/store/jby8m0n4b5hm3jsfrabsi0ixw92cfhwa-bftpd-4.8/share/man
shrinking RPATHs of ELF executables and libraries in /nix/store/jby8m0n4b5hm3jsfrabsi0ixw92cfhwa-bftpd-4.8
shrinking /nix/store/jby8m0n4b5hm3jsfrabsi0ixw92cfhwa-bftpd-4.8/sbin/bftpd
gzipping man pages under /nix/store/jby8m0n4b5hm3jsfrabsi0ixw92cfhwa-bftpd-4.8/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/jby8m0n4b5hm3jsfrabsi0ixw92cfhwa-bftpd-4.8/sbin
patching script interpreter paths in /nix/store/jby8m0n4b5hm3jsfrabsi0ixw92cfhwa-bftpd-4.8
checking for references to /build in /nix/store/jby8m0n4b5hm3jsfrabsi0ixw92cfhwa-bftpd-4.8...
moving /nix/store/jby8m0n4b5hm3jsfrabsi0ixw92cfhwa-bftpd-4.8/sbin/* to /nix/store/jby8m0n4b5hm3jsfrabsi0ixw92cfhwa-bftpd-4.8/bin
/nix/store/jby8m0n4b5hm3jsfrabsi0ixw92cfhwa-bftpd-4.8
```
