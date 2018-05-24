From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.2.20 -> 0.3.0
Date: Thu, 24 May 2018 21:08:25 +0000
Message-ID: <41054.c391863020@nixpkgs.nixlore.dev>
In-Reply-To: <41054@nixpkgs.nixlore.dev>
References: <41054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41054#issuecomment-391863020
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41054&attempt_id=5e8af452-c956-4107-9909-bb0a1fb66dea)

Attempted: openblas

Partial log (click to expand)
```
Install OK!
make[1]: Leaving directory '/build/OpenBLAS-0.3.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/m9r172p1wf5ck8s0glyf9dbz28w55qlq-openblas-0.3.0
shrinking /nix/store/m9r172p1wf5ck8s0glyf9dbz28w55qlq-openblas-0.3.0/lib/libopenblas_armv8p-r0.3.0.dev.so
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/m9r172p1wf5ck8s0glyf9dbz28w55qlq-openblas-0.3.0/lib  /nix/store/m9r172p1wf5ck8s0glyf9dbz28w55qlq-openblas-0.3.0/bin
patching script interpreter paths in /nix/store/m9r172p1wf5ck8s0glyf9dbz28w55qlq-openblas-0.3.0
checking for references to /build in /nix/store/m9r172p1wf5ck8s0glyf9dbz28w55qlq-openblas-0.3.0...
/nix/store/m9r172p1wf5ck8s0glyf9dbz28w55qlq-openblas-0.3.0
```
