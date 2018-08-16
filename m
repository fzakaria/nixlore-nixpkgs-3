From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] splix: install color profiles and enable JBIG
Date: Thu, 16 Aug 2018 14:03:25 +0000
Message-ID: <45111.c413556612@nixpkgs.nixlore.dev>
In-Reply-To: <45111@nixpkgs.nixlore.dev>
References: <45111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45111#issuecomment-413556612
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45111&attempt_id=1168a937-ee98-4671-a98d-badb415bb8da)

Attempted: splix

Partial log (click to expand)
```

post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/abgqrqn2g01v9wbzwvmcqs7zy9ny7dnq-splix-svn-315
shrinking /nix/store/abgqrqn2g01v9wbzwvmcqs7zy9ny7dnq-splix-svn-315/lib/cups/filter/pstoqpdl
shrinking /nix/store/abgqrqn2g01v9wbzwvmcqs7zy9ny7dnq-splix-svn-315/lib/cups/filter/rastertoqpdl
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/abgqrqn2g01v9wbzwvmcqs7zy9ny7dnq-splix-svn-315/lib
patching script interpreter paths in /nix/store/abgqrqn2g01v9wbzwvmcqs7zy9ny7dnq-splix-svn-315
checking for references to /build in /nix/store/abgqrqn2g01v9wbzwvmcqs7zy9ny7dnq-splix-svn-315...
/nix/store/abgqrqn2g01v9wbzwvmcqs7zy9ny7dnq-splix-svn-315
```
