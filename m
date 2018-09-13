From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceres-solver: fix darwin build
Date: Thu, 13 Sep 2018 21:07:15 +0000
Message-ID: <46626.c421153505@nixpkgs.nixlore.dev>
In-Reply-To: <46626@nixpkgs.nixlore.dev>
References: <46626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46626#issuecomment-421153505
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46626&attempt_id=dee4b4bd-43b0-493d-8ae4-9cba60e3b1a1)

Attempted: ceres-solver

Partial log (click to expand)
```
-- Installing: /nix/store/9j7bv5r05037lvwxxhx0xgr4fhm16lwy-ceres-solver-1.14.0/lib64/cmake/Ceres/FindGflags.cmake
-- Installing: /nix/store/9j7bv5r05037lvwxxhx0xgr4fhm16lwy-ceres-solver-1.14.0/lib64/libceres.a
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9j7bv5r05037lvwxxhx0xgr4fhm16lwy-ceres-solver-1.14.0
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9j7bv5r05037lvwxxhx0xgr4fhm16lwy-ceres-solver-1.14.0/lib64
patching script interpreter paths in /nix/store/9j7bv5r05037lvwxxhx0xgr4fhm16lwy-ceres-solver-1.14.0
checking for references to /build in /nix/store/9j7bv5r05037lvwxxhx0xgr4fhm16lwy-ceres-solver-1.14.0...
moving /nix/store/9j7bv5r05037lvwxxhx0xgr4fhm16lwy-ceres-solver-1.14.0/lib64/* to /nix/store/9j7bv5r05037lvwxxhx0xgr4fhm16lwy-ceres-solver-1.14.0/lib
/nix/store/9j7bv5r05037lvwxxhx0xgr4fhm16lwy-ceres-solver-1.14.0
```
