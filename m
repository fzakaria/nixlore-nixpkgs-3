From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vifm: 0.9.1 -> 0.10
Date: Sun, 18 Nov 2018 06:51:32 +0000
Message-ID: <50544.c439671958@nixpkgs.nixlore.dev>
In-Reply-To: <50544@nixpkgs.nixlore.dev>
References: <50544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50544#issuecomment-439671958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50544&attempt_id=b52be629-9941-4ec8-91a8-1de9f44251ca)

Attempted: vifm

Partial log (click to expand)
```
shrinking /nix/store/4r3x7yr5h0z3h1ll69a0dn9rvxmgs23k-vifm-0.10/bin/vifm
gzipping man pages under /nix/store/4r3x7yr5h0z3h1ll69a0dn9rvxmgs23k-vifm-0.10/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4r3x7yr5h0z3h1ll69a0dn9rvxmgs23k-vifm-0.10/bin
patching script interpreter paths in /nix/store/4r3x7yr5h0z3h1ll69a0dn9rvxmgs23k-vifm-0.10
/nix/store/4r3x7yr5h0z3h1ll69a0dn9rvxmgs23k-vifm-0.10/share/vifm/vifm-media: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
/nix/store/4r3x7yr5h0z3h1ll69a0dn9rvxmgs23k-vifm-0.10/bin/vifm-screen-split: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/4r3x7yr5h0z3h1ll69a0dn9rvxmgs23k-vifm-0.10/bin/vifm-pause: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/4r3x7yr5h0z3h1ll69a0dn9rvxmgs23k-vifm-0.10...
/nix/store/4r3x7yr5h0z3h1ll69a0dn9rvxmgs23k-vifm-0.10
```
