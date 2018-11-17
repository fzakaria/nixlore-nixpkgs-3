From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] trivial: random fixes
Date: Sat, 17 Nov 2018 10:40:58 +0000
Message-ID: <50491.c439607210@nixpkgs.nixlore.dev>
In-Reply-To: <50491@nixpkgs.nixlore.dev>
References: <50491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50491#issuecomment-439607210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50491&attempt_id=3cfb6bc7-da61-4033-b8a0-1d33e6015db0)

Attempted: cmake_2_8, datefudge, mdf2iso, mr

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/26pybyalw5xrb379hmznfdlnzffgppi4-mr-1.20180726
gzipping man pages under /nix/store/26pybyalw5xrb379hmznfdlnzffgppi4-mr-1.20180726/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/26pybyalw5xrb379hmznfdlnzffgppi4-mr-1.20180726/bin
patching script interpreter paths in /nix/store/26pybyalw5xrb379hmznfdlnzffgppi4-mr-1.20180726
checking for references to /build in /nix/store/26pybyalw5xrb379hmznfdlnzffgppi4-mr-1.20180726...
/nix/store/izj6crmhfycchjrrj2rrnwphjwgfv1pj-cmake-2.8.12.2
/nix/store/f7d74kvys40ip24axvm3jhgc3b6hjz4r-datefudge-1.22
/nix/store/fznf5b79shh9y7srssjbxqv43apw4b94-mdf2iso-0.3.1
/nix/store/26pybyalw5xrb379hmznfdlnzffgppi4-mr-1.20180726
```
