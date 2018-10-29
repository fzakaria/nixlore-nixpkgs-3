From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmrconfig: 2018-10-20 -> 2018-10-29
Date: Mon, 29 Oct 2018 19:14:57 +0000
Message-ID: <49419.c434042805@nixpkgs.nixlore.dev>
In-Reply-To: <49419@nixpkgs.nixlore.dev>
References: <49419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49419#issuecomment-434042805
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49419&attempt_id=619f3a06-dedc-4d4a-a895-8182fcb0cd70)

Attempted: dmrconfig

Partial log (click to expand)
```
install flags: SHELL=/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash install
install -c -s dmrconfig /nix/store/sy06nfpb5hkkyfhag98xy57g07zxdni1-dmrconfig-2018-10-29/bin/dmrconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/sy06nfpb5hkkyfhag98xy57g07zxdni1-dmrconfig-2018-10-29
shrinking /nix/store/sy06nfpb5hkkyfhag98xy57g07zxdni1-dmrconfig-2018-10-29/bin/dmrconfig
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sy06nfpb5hkkyfhag98xy57g07zxdni1-dmrconfig-2018-10-29/bin
patching script interpreter paths in /nix/store/sy06nfpb5hkkyfhag98xy57g07zxdni1-dmrconfig-2018-10-29
checking for references to /build in /nix/store/sy06nfpb5hkkyfhag98xy57g07zxdni1-dmrconfig-2018-10-29...
/nix/store/sy06nfpb5hkkyfhag98xy57g07zxdni1-dmrconfig-2018-10-29
```
