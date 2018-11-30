From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.drmaa: init at 0.7.9
Date: Fri, 30 Nov 2018 22:01:24 +0000
Message-ID: <50900.c443352953@nixpkgs.nixlore.dev>
In-Reply-To: <50900@nixpkgs.nixlore.dev>
References: <50900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50900#issuecomment-443352953
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50900&attempt_id=d77ffc51-7d6b-4fa9-b82b-594e892ccabf)

Attempted: libcondordrmaa

Partial log (click to expand)
```
a - iniparser.o
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/q7mg90s6nc1bja1w5k651bp97nxn291d-libcondordrmaa-1.6.2
shrinking /nix/store/q7mg90s6nc1bja1w5k651bp97nxn291d-libcondordrmaa-1.6.2/lib/libdrmaa.so
strip is /nix/store/bbla06nbjnpi55x9b3zm945vq1mf5fbh-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q7mg90s6nc1bja1w5k651bp97nxn291d-libcondordrmaa-1.6.2/lib
patching script interpreter paths in /nix/store/q7mg90s6nc1bja1w5k651bp97nxn291d-libcondordrmaa-1.6.2
checking for references to /build/ in /nix/store/q7mg90s6nc1bja1w5k651bp97nxn291d-libcondordrmaa-1.6.2...
/nix/store/q7mg90s6nc1bja1w5k651bp97nxn291d-libcondordrmaa-1.6.2
```
