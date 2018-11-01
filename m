From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bump: pythonPackages.simanneal, fastjet, herwig
Date: Thu, 01 Nov 2018 03:06:09 +0000
Message-ID: <49573.c434915937@nixpkgs.nixlore.dev>
In-Reply-To: <49573@nixpkgs.nixlore.dev>
References: <49573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49573#issuecomment-434915937
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49573&attempt_id=f995e74e-7484-4777-93f5-7484ec207075)

Attempted: python2Packages.simanneal, python3Packages.simanneal, fastjet, herwig

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-herwig-7.1.4.drv-0/Herwig-7.1.4'
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/aywgqhm47ddkp4jdga5gfn5xswjxz2ya-herwig-7.1.4/lib  /nix/store/aywgqhm47ddkp4jdga5gfn5xswjxz2ya-herwig-7.1.4/bin
patching script interpreter paths in /nix/store/aywgqhm47ddkp4jdga5gfn5xswjxz2ya-herwig-7.1.4
/nix/store/aywgqhm47ddkp4jdga5gfn5xswjxz2ya-herwig-7.1.4/bin/herwig-config: interpreter directive changed from " /usr/bin/env bash" to "/nix/store/n9hba031gjky8hpjgx9fnlaxhidyzxbz-bash-4.4-p23/bin/bash"
/nix/store/8irc0mkf65hrbpd9wm24bdggnbk9cxnm-python2.7-simanneal-0.4.2
/nix/store/i9nlf0p3qb4jgbnzv29bnh9hklsxrgik-python3.6-simanneal-0.4.2
/nix/store/kxr2f4dx1vahjc9n27lpmzsagihkbjhf-fastjet-3.3.2
/nix/store/aywgqhm47ddkp4jdga5gfn5xswjxz2ya-herwig-7.1.4
```
