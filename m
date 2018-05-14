From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byacc: 20170709 -> 20180510
Date: Mon, 14 May 2018 13:01:21 +0000
Message-ID: <40499.c388808135@nixpkgs.nixlore.dev>
In-Reply-To: <40499@nixpkgs.nixlore.dev>
References: <40499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40499#issuecomment-388808135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40499&attempt_id=83464986-01d4-4241-860c-17b64f452329)

Attempted: byacc

Partial log (click to expand)
```
/nix/store/jy9knxp7nmw80jkf932axrs1b4p9k4hi-coreutils-8.29/bin/install -c yacc /nix/store/z8i5f145zpz750hvcbjlncy8kqak8zv2-byacc-20180510/bin/`echo yacc        | sed 's/$//'       |sed 's,x,x,'|sed 's/$//'`
/nix/store/jy9knxp7nmw80jkf932axrs1b4p9k4hi-coreutils-8.29/bin/install -c -m 644 ./yacc.1 /nix/store/z8i5f145zpz750hvcbjlncy8kqak8zv2-byacc-20180510/share/man/man1/`echo yacc.1| sed 's/1$//'|sed 's,x,x,'|sed 's/$/1/'`
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/z8i5f145zpz750hvcbjlncy8kqak8zv2-byacc-20180510
shrinking /nix/store/z8i5f145zpz750hvcbjlncy8kqak8zv2-byacc-20180510/bin/yacc
gzipping man pages under /nix/store/z8i5f145zpz750hvcbjlncy8kqak8zv2-byacc-20180510/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/z8i5f145zpz750hvcbjlncy8kqak8zv2-byacc-20180510/bin
patching script interpreter paths in /nix/store/z8i5f145zpz750hvcbjlncy8kqak8zv2-byacc-20180510
checking for references to /build in /nix/store/z8i5f145zpz750hvcbjlncy8kqak8zv2-byacc-20180510...
```
