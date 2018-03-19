From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browserpass: 2.0.11 -> 2.0.13
Date: Mon, 19 Mar 2018 23:29:28 +0000
Message-ID: <37387.c374420622@nixpkgs.nixlore.dev>
In-Reply-To: <37387@nixpkgs.nixlore.dev>
References: <37387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37387#issuecomment-374420622
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37387&attempt_id=cd381347-bbe2-4116-9171-09ae83ec1fd8)

Attempted: browserpass

Partial log (click to expand)
```
/private/tmp/nix-build-browserpass-2.0.13.drv-0/go /private/tmp/nix-build-browserpass-2.0.13.drv-0
/private/tmp/nix-build-browserpass-2.0.13.drv-0
post-installation fixup
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/nbkxanaxgji4s82pj98dnnndsqk01ydk-browserpass-2.0.13-bin/lib  /nix/store/nbkxanaxgji4s82pj98dnnndsqk01ydk-browserpass-2.0.13-bin/bin
patching script interpreter paths in /nix/store/nbkxanaxgji4s82pj98dnnndsqk01ydk-browserpass-2.0.13-bin
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/l80brjhyh56dr27wfxiiqhidqjy2l2cj-browserpass-2.0.13
/nix/store/l80brjhyh56dr27wfxiiqhidqjy2l2cj-browserpass-2.0.13/share/go/src/github.com/dannyvankooten/browserpass/install.sh: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/8hdxjv3m14jgdnawi5l0mz2h59qkk2g9-bash-4.4-p19/bin/bash"
/nix/store/nbkxanaxgji4s82pj98dnnndsqk01ydk-browserpass-2.0.13-bin
```
