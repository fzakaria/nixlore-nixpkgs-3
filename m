From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_5: 5.0.1 -> 5.0.2
Date: Mon, 21 May 2018 10:35:38 +0000
Message-ID: <40875.c390617924@nixpkgs.nixlore.dev>
In-Reply-To: <40875@nixpkgs.nixlore.dev>
References: <40875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40875#issuecomment-390617924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40875&attempt_id=45f534ff-e7d3-44df-8003-020ccee31bb8)

Attempted: llvm_5

Partial log (click to expand)
```
/nix/store/lz8mfyd61sjp1z8gqalhjr3gyxr95blj-llvm-5.0.2-python/share/opt-viewer/opt-stats.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/vhz9s1dzzbndz032dysnixj8mxyfl30s-python-2.7.14/bin/python2.7"
/nix/store/lz8mfyd61sjp1z8gqalhjr3gyxr95blj-llvm-5.0.2-python/share/opt-viewer/opt-diff.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/vhz9s1dzzbndz032dysnixj8mxyfl30s-python-2.7.14/bin/python2.7"
checking for references to /build in /nix/store/lz8mfyd61sjp1z8gqalhjr3gyxr95blj-llvm-5.0.2-python...
shrinking RPATHs of ELF executables and libraries in /nix/store/94vpmwh35pa0c8bia72p9d5shgzy6rn3-llvm-5.0.2-lib
shrinking /nix/store/94vpmwh35pa0c8bia72p9d5shgzy6rn3-llvm-5.0.2-lib/lib/libLLVM-5.0.so
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/94vpmwh35pa0c8bia72p9d5shgzy6rn3-llvm-5.0.2-lib/lib
patching script interpreter paths in /nix/store/94vpmwh35pa0c8bia72p9d5shgzy6rn3-llvm-5.0.2-lib
checking for references to /build in /nix/store/94vpmwh35pa0c8bia72p9d5shgzy6rn3-llvm-5.0.2-lib...
/nix/store/j0shb5byalhjb63gy984l1y7h4i6453m-llvm-5.0.2
```
