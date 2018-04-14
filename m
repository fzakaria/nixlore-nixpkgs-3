From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] testssl: 2.9.5-4 -> 2.9.5-5
Date: Sat, 14 Apr 2018 18:50:21 +0000
Message-ID: <38936.c381351288@nixpkgs.nixlore.dev>
In-Reply-To: <38936@nixpkgs.nixlore.dev>
References: <38936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38936#issuecomment-381351288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38936&attempt_id=1f71f9b5-906a-4ddb-939c-bcd2e71e93c1)

Attempted: testssl

Partial log (click to expand)
```
no Makefile, doing nothing
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/p1vlw5bh5hpgrrpqhk1vcd5pamgkpzk1-testssl.sh-2.9.5-5
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p1vlw5bh5hpgrrpqhk1vcd5pamgkpzk1-testssl.sh-2.9.5-5/bin 
patching script interpreter paths in /nix/store/p1vlw5bh5hpgrrpqhk1vcd5pamgkpzk1-testssl.sh-2.9.5-5
/nix/store/p1vlw5bh5hpgrrpqhk1vcd5pamgkpzk1-testssl.sh-2.9.5-5/bin/.testssl.sh-wrapped: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/p1vlw5bh5hpgrrpqhk1vcd5pamgkpzk1-testssl.sh-2.9.5-5...
/nix/store/p1vlw5bh5hpgrrpqhk1vcd5pamgkpzk1-testssl.sh-2.9.5-5
```
