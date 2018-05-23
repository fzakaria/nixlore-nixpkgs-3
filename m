From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvm, top-level: Baby steps towards cross support
Date: Wed, 23 May 2018 05:14:18 +0000
Message-ID: <40961.c391222668@nixpkgs.nixlore.dev>
In-Reply-To: <40961@nixpkgs.nixlore.dev>
References: <40961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40961#issuecomment-391222668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40961&attempt_id=55468b27-8ce8-4502-8229-10c603cd5b44)

Attempted: llvm

Partial log (click to expand)
```
/nix/store/pskvivaqfn92jiiw30kwg32d33d1ak48-llvm-5.0.1-python/share/opt-viewer/opt-stats.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/vhz9s1dzzbndz032dysnixj8mxyfl30s-python-2.7.14/bin/python2.7"
/nix/store/pskvivaqfn92jiiw30kwg32d33d1ak48-llvm-5.0.1-python/share/opt-viewer/opt-diff.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/vhz9s1dzzbndz032dysnixj8mxyfl30s-python-2.7.14/bin/python2.7"
checking for references to /build in /nix/store/pskvivaqfn92jiiw30kwg32d33d1ak48-llvm-5.0.1-python...
shrinking RPATHs of ELF executables and libraries in /nix/store/35q99mahim3gihys7d7g6xciwfika7fi-llvm-5.0.1-lib
shrinking /nix/store/35q99mahim3gihys7d7g6xciwfika7fi-llvm-5.0.1-lib/lib/libLLVM-5.0.so
strip is /nix/store/jk6j4lh9v5mvjdbdc35sj0zffhhf6s56-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/35q99mahim3gihys7d7g6xciwfika7fi-llvm-5.0.1-lib/lib
patching script interpreter paths in /nix/store/35q99mahim3gihys7d7g6xciwfika7fi-llvm-5.0.1-lib
checking for references to /build in /nix/store/35q99mahim3gihys7d7g6xciwfika7fi-llvm-5.0.1-lib...
/nix/store/04vd1yznqdzqpphj946hnkc88xaxf59x-llvm-5.0.1
```
