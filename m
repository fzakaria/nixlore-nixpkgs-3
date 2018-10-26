From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmrconfig: init at 2018-10-20
Date: Fri, 26 Oct 2018 18:04:28 +0000
Message-ID: <49052.c433494823@nixpkgs.nixlore.dev>
In-Reply-To: <49052@nixpkgs.nixlore.dev>
References: <49052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49052#issuecomment-433494823
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49052&attempt_id=8d4d9378-7ac9-4a13-b73c-316282d9076b)

Attempted: dmrconfig

Partial log (click to expand)
```
install flags: SHELL=/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash install
install -c -s dmrconfig /nix/store/iyywsa0x085qwgmnyz63p7pip8jql6sa-dmrconfig-2018-10-20/bin/dmrconfig
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/iyywsa0x085qwgmnyz63p7pip8jql6sa-dmrconfig-2018-10-20
shrinking /nix/store/iyywsa0x085qwgmnyz63p7pip8jql6sa-dmrconfig-2018-10-20/bin/dmrconfig
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/iyywsa0x085qwgmnyz63p7pip8jql6sa-dmrconfig-2018-10-20/bin
patching script interpreter paths in /nix/store/iyywsa0x085qwgmnyz63p7pip8jql6sa-dmrconfig-2018-10-20
checking for references to /build in /nix/store/iyywsa0x085qwgmnyz63p7pip8jql6sa-dmrconfig-2018-10-20...
/nix/store/iyywsa0x085qwgmnyz63p7pip8jql6sa-dmrconfig-2018-10-20
```
