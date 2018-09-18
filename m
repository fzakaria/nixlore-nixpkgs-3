From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musl: apply upstream fix for locking race, minor cleanup
Date: Tue, 18 Sep 2018 22:46:28 +0000
Message-ID: <46870.c422583418@nixpkgs.nixlore.dev>
In-Reply-To: <46870@nixpkgs.nixlore.dev>
References: <46870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46870#issuecomment-422583418
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46870&attempt_id=e38d3bc2-216c-4524-af92-e8f0190d066c)

Attempted: musl

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/8kvhnw3ndxaal00h3gh2r2zn17fqcyj7-musl-1.1.20-dev
patching script interpreter paths in /nix/store/8kvhnw3ndxaal00h3gh2r2zn17fqcyj7-musl-1.1.20-dev
/nix/store/8kvhnw3ndxaal00h3gh2r2zn17fqcyj7-musl-1.1.20-dev/bin/ld.musl-clang: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/8kvhnw3ndxaal00h3gh2r2zn17fqcyj7-musl-1.1.20-dev/bin/musl-clang: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/8kvhnw3ndxaal00h3gh2r2zn17fqcyj7-musl-1.1.20-dev/bin/musl-gcc: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/8kvhnw3ndxaal00h3gh2r2zn17fqcyj7-musl-1.1.20-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/p6a5jk8mg5z1is4svb6fm74mf7r12vs1-musl-1.1.20-debug
patching script interpreter paths in /nix/store/p6a5jk8mg5z1is4svb6fm74mf7r12vs1-musl-1.1.20-debug
checking for references to /build in /nix/store/p6a5jk8mg5z1is4svb6fm74mf7r12vs1-musl-1.1.20-debug...
/nix/store/3y0didcf35mxndlsmf1w1p399vn5z66x-musl-1.1.20
```
