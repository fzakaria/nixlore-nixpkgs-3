From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.atomman: init at 1.2.3
Date: Wed, 31 Oct 2018 16:20:43 +0000
Message-ID: <48183.c434752088@nixpkgs.nixlore.dev>
In-Reply-To: <48183@nixpkgs.nixlore.dev>
References: <48183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48183#issuecomment-434752088
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48183&attempt_id=6ccd8ab6-497a-44fc-b680-7198ba7cb6c1)

Attempted: python2.pkgs.atomman, python3.pkgs.atomman

Partial log (click to expand)
```
Requirement already satisfied: setuptools in /nix/store/lzlwmzcg98hrvr1ri721sbm2jisir07l-python3.6-bootstrapped-pip-18.1/lib/python3.6/site-packages (from kiwisolver>=1.0.1->matplotlib->atomman==1.2.3) (40.4.3)
Installing collected packages: atomman
Successfully installed atomman-1.2.3
/private/tmp/nix-build-python3.6-atomman-1.2.3.drv-0/atomman-1.2.3
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jj7cy2vmr7vs24gn0pp5f348bzvl5l8a-python3.6-atomman-1.2.3/lib
patching script interpreter paths in /nix/store/jj7cy2vmr7vs24gn0pp5f348bzvl5l8a-python3.6-atomman-1.2.3
/nix/store/8wb5jdl6kyvfpm27jf2l1409md52j50n-python2.7-atomman-1.2.3
/nix/store/jj7cy2vmr7vs24gn0pp5f348bzvl5l8a-python3.6-atomman-1.2.3
```
