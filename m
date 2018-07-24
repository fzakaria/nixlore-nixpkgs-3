From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pakcs: 1.14.0 -> 2.0.2
Date: Tue, 24 Jul 2018 17:21:00 +0000
Message-ID: <43971.c407484664@nixpkgs.nixlore.dev>
In-Reply-To: <43971@nixpkgs.nixlore.dev>
References: <43971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43971#issuecomment-407484664
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43971&attempt_id=a3d44129-dd6d-47fd-a360-8aeef3b85423)

Attempted: pakcs

Partial log (click to expand)
```
/nix/store/cglapswlkv4dhjpy2abydji4ygf8w05j-swi-prolog-7.6.4/lib/swipl-7.6.4/doc/packages/examples/jpl/java/SemWeb/run.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/sh"
/nix/store/cglapswlkv4dhjpy2abydji4ygf8w05j-swi-prolog-7.6.4/lib/swipl-7.6.4/doc/packages/examples/jpl/java/Zahed/run.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/sh"
/nix/store/cglapswlkv4dhjpy2abydji4ygf8w05j-swi-prolog-7.6.4/lib/swipl-7.6.4/doc/packages/examples/jpl/java/Exceptions/run.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/sh"
/nix/store/cglapswlkv4dhjpy2abydji4ygf8w05j-swi-prolog-7.6.4/lib/swipl-7.6.4/doc/packages/examples/jpl/java/Test/run.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/sh"
/nix/store/cglapswlkv4dhjpy2abydji4ygf8w05j-swi-prolog-7.6.4/lib/swipl-7.6.4/doc/packages/examples/jpl/java/FamilyMT/run.sh: interpreter directive changed from "/bin/sh" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/sh"
/nix/store/cglapswlkv4dhjpy2abydji4ygf8w05j-swi-prolog-7.6.4/lib/swipl-7.6.4/doc/packages/examples/http/linux-init-script: interpreter directive changed from "/bin/sh" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/sh"
/nix/store/cglapswlkv4dhjpy2abydji4ygf8w05j-swi-prolog-7.6.4/lib/swipl-7.6.4/customize/edit: interpreter directive changed from "/bin/sh -f" to "/nix/store/fcyxw5aslw3a82p33x5lhckj0mr6g1s4-bash-4.4-p23/bin/sh -f"
checking for references to /build in /nix/store/cglapswlkv4dhjpy2abydji4ygf8w05j-swi-prolog-7.6.4...
cannot build derivation '/nix/store/cbcmnias00lkn1ykialb4mlsw5fzfk7a-pakcs-2.0.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/cbcmnias00lkn1ykialb4mlsw5fzfk7a-pakcs-2.0.2.drv' failed
```
