From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rivet: 2.7.0 -> 2.7.1
Date: Wed, 15 Aug 2018 08:27:36 +0000
Message-ID: <45044.c413129497@nixpkgs.nixlore.dev>
In-Reply-To: <45044@nixpkgs.nixlore.dev>
References: <45044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45044#issuecomment-413129497
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45044&attempt_id=a46eb374-60af-43d0-b36a-3d3cd5c33da5)

Attempted: rivet, yoda

Partial log (click to expand)
```
  File "/private/tmp/nix-build-rivet-2.6.1.drv-0/Rivet-2.6.1/pyext/build/lib.macosx-10.10-x86_64-2.7/rivet/__init__.py", line 12, in <module>
    from rivet.core import *
ImportError: dlopen(/private/tmp/nix-build-rivet-2.6.1.drv-0/Rivet-2.6.1/pyext/build/lib.macosx-10.10-x86_64-2.7/rivet/core.so, 10): Library not loaded: /nix/store/f01wy7kh5d1qcra2nw9dmlxnv5s5acsf-rivet-2.6.1/lib/libRivet.dylib
  Referenced from: /private/tmp/nix-build-rivet-2.6.1.drv-0/Rivet-2.6.1/pyext/build/lib.macosx-10.10-x86_64-2.7/rivet/core.so
  Reason: image not found
make[1]: *** [Makefile:597: analyses.html] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-rivet-2.6.1.drv-0/Rivet-2.6.1/doc'
make: *** [Makefile:556: all-recursive] Error 1
builder for '/nix/store/b3a13zjk20x2j7pym9gskdcdnndd1qwz-rivet-2.6.1.drv' failed with exit code 2
error: build of '/nix/store/b3a13zjk20x2j7pym9gskdcdnndd1qwz-rivet-2.6.1.drv' failed
```
