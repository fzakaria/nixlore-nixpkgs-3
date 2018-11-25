From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ckbcomp: 1.133 -> 1.187
Date: Sun, 25 Nov 2018 00:38:58 +0000
Message-ID: <51003.c441406421@nixpkgs.nixlore.dev>
In-Reply-To: <51003@nixpkgs.nixlore.dev>
References: <51003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51003#issuecomment-441406421
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51003&attempt_id=f1689dea-d588-498c-be51-fde5dd3e35f2)

Attempted: ckbcomp

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qnv3zcqfrvs0clshpajpc6rgykf9smm6-ckbcomp-1.187
gzipping man pages under /nix/store/qnv3zcqfrvs0clshpajpc6rgykf9smm6-ckbcomp-1.187/share/man/
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qnv3zcqfrvs0clshpajpc6rgykf9smm6-ckbcomp-1.187/bin
patching script interpreter paths in /nix/store/qnv3zcqfrvs0clshpajpc6rgykf9smm6-ckbcomp-1.187
/nix/store/qnv3zcqfrvs0clshpajpc6rgykf9smm6-ckbcomp-1.187/bin/ckbcomp: interpreter directive changed from "/usr/bin/perl" to "/nix/store/1dzsd6drn31dgp3hk74x2h87j6jdj55b-perl-5.28.0/bin/perl"
checking for references to /build in /nix/store/qnv3zcqfrvs0clshpajpc6rgykf9smm6-ckbcomp-1.187...
/nix/store/qnv3zcqfrvs0clshpajpc6rgykf9smm6-ckbcomp-1.187
```
