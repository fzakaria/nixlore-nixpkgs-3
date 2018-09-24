From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 2.9.5-6 -> 2.9.5-7
Date: Mon, 24 Sep 2018 15:38:37 +0000
Message-ID: <47274.c424020461@nixpkgs.nixlore.dev>
In-Reply-To: <47274@nixpkgs.nixlore.dev>
References: <47274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47274#issuecomment-424020461
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47274&attempt_id=76430905-13e6-4cbb-ab23-dbae36972a7a)

Attempted: testssl

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/58bm5glpkc8kcpjj8dy9pv8bw5cfcq1n-testssl.sh-2.9.5-7
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/58bm5glpkc8kcpjj8dy9pv8bw5cfcq1n-testssl.sh-2.9.5-7/bin
patching script interpreter paths in /nix/store/58bm5glpkc8kcpjj8dy9pv8bw5cfcq1n-testssl.sh-2.9.5-7
/nix/store/58bm5glpkc8kcpjj8dy9pv8bw5cfcq1n-testssl.sh-2.9.5-7/bin/.testssl.sh-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/58bm5glpkc8kcpjj8dy9pv8bw5cfcq1n-testssl.sh-2.9.5-7...
/nix/store/58bm5glpkc8kcpjj8dy9pv8bw5cfcq1n-testssl.sh-2.9.5-7
```
