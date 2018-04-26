From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] batctl: 2018.0 -> 2018.1
Date: Thu, 26 Apr 2018 15:13:19 +0000
Message-ID: <39560.c384677813@nixpkgs.nixlore.dev>
In-Reply-To: <39560@nixpkgs.nixlore.dev>
References: <39560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39560#issuecomment-384677813
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39560&attempt_id=00fe2698-52c3-402a-a4fc-6ec4339296e9)

Attempted: batctl

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/khmir7ln0j0n25i1nlwrzcrxb0g2als4-batctl-2018.1
shrinking /nix/store/khmir7ln0j0n25i1nlwrzcrxb0g2als4-batctl-2018.1/sbin/batctl
gzipping man pages under /nix/store/khmir7ln0j0n25i1nlwrzcrxb0g2als4-batctl-2018.1/share/man/
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/khmir7ln0j0n25i1nlwrzcrxb0g2als4-batctl-2018.1/sbin
patching script interpreter paths in /nix/store/khmir7ln0j0n25i1nlwrzcrxb0g2als4-batctl-2018.1
checking for references to /build in /nix/store/khmir7ln0j0n25i1nlwrzcrxb0g2als4-batctl-2018.1...
moving /nix/store/khmir7ln0j0n25i1nlwrzcrxb0g2als4-batctl-2018.1/sbin/* to /nix/store/khmir7ln0j0n25i1nlwrzcrxb0g2als4-batctl-2018.1/bin
/nix/store/khmir7ln0j0n25i1nlwrzcrxb0g2als4-batctl-2018.1
```
