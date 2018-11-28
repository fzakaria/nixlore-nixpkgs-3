From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [18.09] mtools 4.0.18 -> 4.0.21
Date: Wed, 28 Nov 2018 03:26:13 +0000
Message-ID: <51159.c442305926@nixpkgs.nixlore.dev>
In-Reply-To: <51159@nixpkgs.nixlore.dev>
References: <51159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51159#issuecomment-442305926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51159&attempt_id=020e44d3-45df-47d3-805b-2de0891e3a9c)

Attempted: mtools

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/cpvp1z9davva5qyksalc1v1ycflc7djn-mtools-4.0.21/bin
patching script interpreter paths in /nix/store/cpvp1z9davva5qyksalc1v1ycflc7djn-mtools-4.0.21
/nix/store/cpvp1z9davva5qyksalc1v1ycflc7djn-mtools-4.0.21/bin/amuFormat.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/cpvp1z9davva5qyksalc1v1ycflc7djn-mtools-4.0.21/bin/mcomp: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/cpvp1z9davva5qyksalc1v1ycflc7djn-mtools-4.0.21/bin/tgz: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/cpvp1z9davva5qyksalc1v1ycflc7djn-mtools-4.0.21/bin/uz: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/cpvp1z9davva5qyksalc1v1ycflc7djn-mtools-4.0.21/bin/mxtar: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/cpvp1z9davva5qyksalc1v1ycflc7djn-mtools-4.0.21/bin/mcheck: interpreter directive changed from "/bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/cpvp1z9davva5qyksalc1v1ycflc7djn-mtools-4.0.21...
/nix/store/cpvp1z9davva5qyksalc1v1ycflc7djn-mtools-4.0.21
```
