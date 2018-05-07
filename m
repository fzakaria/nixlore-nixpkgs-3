From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unbound: 1.7.0 -> 1.7.1
Date: Mon, 07 May 2018 05:04:39 +0000
Message-ID: <40060.c386958101@nixpkgs.nixlore.dev>
In-Reply-To: <40060@nixpkgs.nixlore.dev>
References: <40060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40060#issuecomment-386958101
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40060&attempt_id=3b415319-d022-4e16-85f2-125244c25fa7)

Attempted: unbound

Partial log (click to expand)
```
strip is /nix/store/pjfm07gclyzz5csx7kqdr4ji2gjzwizk-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ry2rf15aq2pa50zr893zgxlhcd9va8il-unbound-1.7.1-lib/lib
patching script interpreter paths in /nix/store/ry2rf15aq2pa50zr893zgxlhcd9va8il-unbound-1.7.1-lib
checking for references to /build in /nix/store/ry2rf15aq2pa50zr893zgxlhcd9va8il-unbound-1.7.1-lib...
shrinking RPATHs of ELF executables and libraries in /nix/store/3i5rg7g3pspfb0s83kqhbsimfd6qsymz-unbound-1.7.1-man
gzipping man pages under /nix/store/3i5rg7g3pspfb0s83kqhbsimfd6qsymz-unbound-1.7.1-man/share/man/
strip is /nix/store/pjfm07gclyzz5csx7kqdr4ji2gjzwizk-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/3i5rg7g3pspfb0s83kqhbsimfd6qsymz-unbound-1.7.1-man
checking for references to /build in /nix/store/3i5rg7g3pspfb0s83kqhbsimfd6qsymz-unbound-1.7.1-man...
/nix/store/3g390i06k8hvvkwlkzyy9qg9ghq0z0cn-unbound-1.7.1
```
