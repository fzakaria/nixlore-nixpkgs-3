From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qpid-cpp: fix build
Date: Tue, 27 Mar 2018 11:46:20 +0000
Message-ID: <37717.c376495366@nixpkgs.nixlore.dev>
In-Reply-To: <37717@nixpkgs.nixlore.dev>
References: <37717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37717#issuecomment-376495366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37717&attempt_id=b32632f9-2370-40e0-95ae-f116a3f2c0a3)

Attempted: qpid-cpp

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z4y9m583vqx97lkrzndszs1sb7v6nk2s-qpid-cpp-1.37.0/lib64  /nix/store/z4y9m583vqx97lkrzndszs1sb7v6nk2s-qpid-cpp-1.37.0/libexec  /nix/store/z4y9m583vqx97lkrzndszs1sb7v6nk2s-qpid-cpp-1.37.0/bin  /nix/store/z4y9m583vqx97lkrzndszs1sb7v6nk2s-qpid-cpp-1.37.0/sbin
patching script interpreter paths in /nix/store/z4y9m583vqx97lkrzndszs1sb7v6nk2s-qpid-cpp-1.37.0
/nix/store/z4y9m583vqx97lkrzndszs1sb7v6nk2s-qpid-cpp-1.37.0/etc/rc.d/init.d/qpidd: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
/nix/store/z4y9m583vqx97lkrzndszs1sb7v6nk2s-qpid-cpp-1.37.0/etc/rc.d/init.d/qpidd-primary: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/z4y9m583vqx97lkrzndszs1sb7v6nk2s-qpid-cpp-1.37.0...
moving /nix/store/z4y9m583vqx97lkrzndszs1sb7v6nk2s-qpid-cpp-1.37.0/sbin/* to /nix/store/z4y9m583vqx97lkrzndszs1sb7v6nk2s-qpid-cpp-1.37.0/bin
moving /nix/store/z4y9m583vqx97lkrzndszs1sb7v6nk2s-qpid-cpp-1.37.0/lib64/* to /nix/store/z4y9m583vqx97lkrzndszs1sb7v6nk2s-qpid-cpp-1.37.0/lib
building '/nix/store/c3j6yllwmsbj1xssvfvvfd881z4siclf-qpid-cpp-1.37.0-env.drv'...
created 56 symlinks in user environment
```
