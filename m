From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openblas: 0.2.20 -> 0.3.0
Date: Thu, 24 May 2018 21:27:17 +0000
Message-ID: <41054.c391868655@nixpkgs.nixlore.dev>
In-Reply-To: <41054@nixpkgs.nixlore.dev>
References: <41054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41054#issuecomment-391868655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41054&attempt_id=d41ee3c8-2c3f-4da4-90ec-a98e2f27f1dc)

Attempted: openblas

Partial log (click to expand)
```
Generating OpenBLASConfigVersion.cmake in /nix/store/prwixff95w9h9y4j3laqvhzz7n4w94pf-openblas-0.3.0/lib/cmake/openblas
Install OK!
make[1]: Leaving directory '/build/OpenBLAS-0.3.0'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/prwixff95w9h9y4j3laqvhzz7n4w94pf-openblas-0.3.0
shrinking /nix/store/prwixff95w9h9y4j3laqvhzz7n4w94pf-openblas-0.3.0/lib/libopenblasp-r0.3.0.dev.so
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/prwixff95w9h9y4j3laqvhzz7n4w94pf-openblas-0.3.0/lib  /nix/store/prwixff95w9h9y4j3laqvhzz7n4w94pf-openblas-0.3.0/bin
patching script interpreter paths in /nix/store/prwixff95w9h9y4j3laqvhzz7n4w94pf-openblas-0.3.0
checking for references to /build in /nix/store/prwixff95w9h9y4j3laqvhzz7n4w94pf-openblas-0.3.0...
```
