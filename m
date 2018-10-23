From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ats2: 0.3.11 -> 0.3.12
Date: Tue, 23 Oct 2018 19:09:08 +0000
Message-ID: <48877.c432380045@nixpkgs.nixlore.dev>
In-Reply-To: <48877@nixpkgs.nixlore.dev>
References: <48877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48877#issuecomment-432380045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48877&attempt_id=cedba7dd-3f0f-45c1-a2ee-67c32e59c1cf)

Attempted: ats2

Partial log (click to expand)
```
shrinking /nix/store/bxkbarsi58f96gwx70yf6nx2as4lxns9-ats2-0.3.12/lib/ats2-postiats-0.3.11/bin/patscc
shrinking /nix/store/bxkbarsi58f96gwx70yf6nx2as4lxns9-ats2-0.3.12/lib/ats2-postiats-0.3.11/bin/patsopt
shrinking /nix/store/bxkbarsi58f96gwx70yf6nx2as4lxns9-ats2-0.3.12/lib/ats2-postiats-0.3.11/bin/myatscc
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bxkbarsi58f96gwx70yf6nx2as4lxns9-ats2-0.3.12/lib  /nix/store/bxkbarsi58f96gwx70yf6nx2as4lxns9-ats2-0.3.12/bin
patching script interpreter paths in /nix/store/bxkbarsi58f96gwx70yf6nx2as4lxns9-ats2-0.3.12
/nix/store/bxkbarsi58f96gwx70yf6nx2as4lxns9-ats2-0.3.12/bin/patscc: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/bxkbarsi58f96gwx70yf6nx2as4lxns9-ats2-0.3.12/bin/patsopt: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/bxkbarsi58f96gwx70yf6nx2as4lxns9-ats2-0.3.12/bin/myatscc: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/bxkbarsi58f96gwx70yf6nx2as4lxns9-ats2-0.3.12...
```
