From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl: 1.1.19 -> 1.1.20
Date: Tue, 04 Sep 2018 21:24:07 +0000
Message-ID: <46064.c418522872@nixpkgs.nixlore.dev>
In-Reply-To: <46064@nixpkgs.nixlore.dev>
References: <46064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46064#issuecomment-418522872
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46064&attempt_id=c4e01037-a9eb-4002-9423-49298fad1527)

Attempted: musl

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/arh9dvng5c40rrggi8mz6kpz0rlq287p-musl-1.1.20-dev
patching script interpreter paths in /nix/store/arh9dvng5c40rrggi8mz6kpz0rlq287p-musl-1.1.20-dev
/nix/store/arh9dvng5c40rrggi8mz6kpz0rlq287p-musl-1.1.20-dev/bin/ld.musl-clang: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/arh9dvng5c40rrggi8mz6kpz0rlq287p-musl-1.1.20-dev/bin/musl-clang: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/arh9dvng5c40rrggi8mz6kpz0rlq287p-musl-1.1.20-dev/bin/musl-gcc: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/arh9dvng5c40rrggi8mz6kpz0rlq287p-musl-1.1.20-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/ir16rhg411ndbaqscbwsczl049w1vaw8-musl-1.1.20-debug
patching script interpreter paths in /nix/store/ir16rhg411ndbaqscbwsczl049w1vaw8-musl-1.1.20-debug
checking for references to /build in /nix/store/ir16rhg411ndbaqscbwsczl049w1vaw8-musl-1.1.20-debug...
/nix/store/rp48h2ndc4giv9i2q1knzl0w2y5bkdn8-musl-1.1.20
```
