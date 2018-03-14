From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closurecompiler: 20170910 -> 20180204
Date: Wed, 14 Mar 2018 20:54:56 +0000
Message-ID: <37019.c373171358@nixpkgs.nixlore.dev>
In-Reply-To: <37019@nixpkgs.nixlore.dev>
References: <37019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37019#issuecomment-373171358
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37019&attempt_id=6e7e732e-1378-430f-859f-5f7793c2ff9c)

Attempted: closurecompiler

Partial log (click to expand)
```
building
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/35n1zlwfnz0m8mh0416pzr11zv1b9r73-closure-compiler-20180204
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/35n1zlwfnz0m8mh0416pzr11zv1b9r73-closure-compiler-20180204/bin 
patching script interpreter paths in /nix/store/35n1zlwfnz0m8mh0416pzr11zv1b9r73-closure-compiler-20180204
checking for references to /tmp/nix-build-closure-compiler-20180204.drv-0 in /nix/store/35n1zlwfnz0m8mh0416pzr11zv1b9r73-closure-compiler-20180204...
/nix/store/35n1zlwfnz0m8mh0416pzr11zv1b9r73-closure-compiler-20180204
```
