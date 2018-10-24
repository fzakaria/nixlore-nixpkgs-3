From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.lmdb: 0.92 -> 0.94
Date: Wed, 24 Oct 2018 10:09:17 +0000
Message-ID: <48985.c432597148@nixpkgs.nixlore.dev>
In-Reply-To: <48985@nixpkgs.nixlore.dev>
References: <48985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48985#issuecomment-432597148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48985&attempt_id=86273e77-3e83-4365-b18b-8d4987462f51)

Attempted: python36Packages.lmdb

Partial log (click to expand)
```
Successfully installed lmdb-0.94
/build/lmdb-0.94
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jsjcq1xi0fwwsvkhwh5glzpfa7cxnm4g-python3.6-lmdb-0.94
shrinking /nix/store/jsjcq1xi0fwwsvkhwh5glzpfa7cxnm4g-python3.6-lmdb-0.94/lib/python3.6/site-packages/lmdb/cpython.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jsjcq1xi0fwwsvkhwh5glzpfa7cxnm4g-python3.6-lmdb-0.94/lib
patching script interpreter paths in /nix/store/jsjcq1xi0fwwsvkhwh5glzpfa7cxnm4g-python3.6-lmdb-0.94
checking for references to /build in /nix/store/jsjcq1xi0fwwsvkhwh5glzpfa7cxnm4g-python3.6-lmdb-0.94...
/nix/store/jsjcq1xi0fwwsvkhwh5glzpfa7cxnm4g-python3.6-lmdb-0.94
```
