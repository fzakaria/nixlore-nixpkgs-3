From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libatomic_ops: 7.6.4 -> 7.6.6
Date: Fri, 07 Sep 2018 01:17:25 +0000
Message-ID: <46253.c419289893@nixpkgs.nixlore.dev>
In-Reply-To: <46253@nixpkgs.nixlore.dev>
References: <46253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46253#issuecomment-419289893
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46253&attempt_id=e3d84b3d-3cdf-46d0-93d0-d29a09e180ae)

Attempted: libatomic_ops

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/p7w48n0f7hq8381214yvxnjcs0j5y5ai-libatomic_ops-7.6.6-dev
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p7w48n0f7hq8381214yvxnjcs0j5y5ai-libatomic_ops-7.6.6-dev/lib
patching script interpreter paths in /nix/store/p7w48n0f7hq8381214yvxnjcs0j5y5ai-libatomic_ops-7.6.6-dev
checking for references to /build in /nix/store/p7w48n0f7hq8381214yvxnjcs0j5y5ai-libatomic_ops-7.6.6-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/bp57vc6f1ssxnx4cx15rpy2hh3b1yrh8-libatomic_ops-7.6.6-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/bp57vc6f1ssxnx4cx15rpy2hh3b1yrh8-libatomic_ops-7.6.6-doc
checking for references to /build in /nix/store/bp57vc6f1ssxnx4cx15rpy2hh3b1yrh8-libatomic_ops-7.6.6-doc...
/nix/store/ayivj8zigaa1n0vga3mvqmwwja6f1mlr-libatomic_ops-7.6.6
```
