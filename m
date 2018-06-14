From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tilix 1.8.1, gtkd 3.8.3
Date: Thu, 14 Jun 2018 21:33:26 +0000
Message-ID: <42047.c397445481@nixpkgs.nixlore.dev>
In-Reply-To: <42047@nixpkgs.nixlore.dev>
References: <42047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42047#issuecomment-397445481
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42047&attempt_id=bc1802a4-0c10-40f7-b630-ee22c053fe64)

Attempted: gtkd, tilix

Partial log (click to expand)
```
Wrapping program /nix/store/28w26nylry5f4jcp4mkl2hlqlmp8vhsw-tilix-1.8.1/bin/tilix
shrinking RPATHs of ELF executables and libraries in /nix/store/28w26nylry5f4jcp4mkl2hlqlmp8vhsw-tilix-1.8.1
shrinking /nix/store/28w26nylry5f4jcp4mkl2hlqlmp8vhsw-tilix-1.8.1/bin/.tilix-wrapped
gzipping man pages under /nix/store/28w26nylry5f4jcp4mkl2hlqlmp8vhsw-tilix-1.8.1/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/28w26nylry5f4jcp4mkl2hlqlmp8vhsw-tilix-1.8.1/bin
patching script interpreter paths in /nix/store/28w26nylry5f4jcp4mkl2hlqlmp8vhsw-tilix-1.8.1
checking for references to /build in /nix/store/28w26nylry5f4jcp4mkl2hlqlmp8vhsw-tilix-1.8.1...
/nix/store/2fp1cbnv6p1d3i0f8k9fz9zwbpp1kmk5-gtkd-3.8.3
/nix/store/28w26nylry5f4jcp4mkl2hlqlmp8vhsw-tilix-1.8.1
```
