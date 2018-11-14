From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mtools: 4.0.19 -> 4.0.20
Date: Wed, 14 Nov 2018 14:52:31 +0000
Message-ID: <50351.c438688683@nixpkgs.nixlore.dev>
In-Reply-To: <50351@nixpkgs.nixlore.dev>
References: <50351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50351#issuecomment-438688683
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50351&attempt_id=3ae7e121-3f8e-4725-b7f6-c3441019802c)

Attempted: mtools

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/kxc5k13b5wpcjn4bmlga3fbsilzwmwsn-mtools-4.0.20/bin
patching script interpreter paths in /nix/store/kxc5k13b5wpcjn4bmlga3fbsilzwmwsn-mtools-4.0.20
/nix/store/kxc5k13b5wpcjn4bmlga3fbsilzwmwsn-mtools-4.0.20/bin/amuFormat.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/kxc5k13b5wpcjn4bmlga3fbsilzwmwsn-mtools-4.0.20/bin/mcomp: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/kxc5k13b5wpcjn4bmlga3fbsilzwmwsn-mtools-4.0.20/bin/tgz: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/kxc5k13b5wpcjn4bmlga3fbsilzwmwsn-mtools-4.0.20/bin/uz: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/kxc5k13b5wpcjn4bmlga3fbsilzwmwsn-mtools-4.0.20/bin/mxtar: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/kxc5k13b5wpcjn4bmlga3fbsilzwmwsn-mtools-4.0.20/bin/mcheck: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/kxc5k13b5wpcjn4bmlga3fbsilzwmwsn-mtools-4.0.20...
/nix/store/kxc5k13b5wpcjn4bmlga3fbsilzwmwsn-mtools-4.0.20
```
