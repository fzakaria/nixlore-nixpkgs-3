From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ats2: 0.3.11 -> 0.3.12
Date: Tue, 23 Oct 2018 19:08:32 +0000
Message-ID: <48877.c432379835@nixpkgs.nixlore.dev>
In-Reply-To: <48877@nixpkgs.nixlore.dev>
References: <48877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48877#issuecomment-432379835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48877&attempt_id=37678e5f-40f3-4aeb-94cb-0c549f4e46d6)

Attempted: ats2

Partial log (click to expand)
```
shrinking /nix/store/bwyjf35jn73hs7a400zdbjrcn6mnvvdw-ats2-0.3.12/lib/ats2-postiats-0.3.11/bin/patsopt
shrinking /nix/store/bwyjf35jn73hs7a400zdbjrcn6mnvvdw-ats2-0.3.12/lib/ats2-postiats-0.3.11/bin/myatscc
shrinking /nix/store/bwyjf35jn73hs7a400zdbjrcn6mnvvdw-ats2-0.3.12/lib/ats2-postiats-0.3.11/bin/patscc
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bwyjf35jn73hs7a400zdbjrcn6mnvvdw-ats2-0.3.12/lib  /nix/store/bwyjf35jn73hs7a400zdbjrcn6mnvvdw-ats2-0.3.12/bin
patching script interpreter paths in /nix/store/bwyjf35jn73hs7a400zdbjrcn6mnvvdw-ats2-0.3.12
/nix/store/bwyjf35jn73hs7a400zdbjrcn6mnvvdw-ats2-0.3.12/bin/patsopt: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/bwyjf35jn73hs7a400zdbjrcn6mnvvdw-ats2-0.3.12/bin/myatscc: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/bwyjf35jn73hs7a400zdbjrcn6mnvvdw-ats2-0.3.12/bin/patscc: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/bwyjf35jn73hs7a400zdbjrcn6mnvvdw-ats2-0.3.12...
```
