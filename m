From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrony: 3.2 -> 3.3
Date: Wed, 11 Apr 2018 08:00:09 +0000
Message-ID: <38735.c380363441@nixpkgs.nixlore.dev>
In-Reply-To: <38735@nixpkgs.nixlore.dev>
References: <38735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38735#issuecomment-380363441
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38735&attempt_id=96d9d436-4205-44da-acb3-06d130377c71)

Attempted: chrony

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/5qg02clkbwapjibprhqgdfvbjixa89z3-chrony-3.3
shrinking /nix/store/5qg02clkbwapjibprhqgdfvbjixa89z3-chrony-3.3/bin/chronyc
shrinking /nix/store/5qg02clkbwapjibprhqgdfvbjixa89z3-chrony-3.3/sbin/chronyd
gzipping man pages under /nix/store/5qg02clkbwapjibprhqgdfvbjixa89z3-chrony-3.3/share/man/
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5qg02clkbwapjibprhqgdfvbjixa89z3-chrony-3.3/bin  /nix/store/5qg02clkbwapjibprhqgdfvbjixa89z3-chrony-3.3/sbin
patching script interpreter paths in /nix/store/5qg02clkbwapjibprhqgdfvbjixa89z3-chrony-3.3
checking for references to /build in /nix/store/5qg02clkbwapjibprhqgdfvbjixa89z3-chrony-3.3...
moving /nix/store/5qg02clkbwapjibprhqgdfvbjixa89z3-chrony-3.3/sbin/* to /nix/store/5qg02clkbwapjibprhqgdfvbjixa89z3-chrony-3.3/bin
/nix/store/5qg02clkbwapjibprhqgdfvbjixa89z3-chrony-3.3
```
