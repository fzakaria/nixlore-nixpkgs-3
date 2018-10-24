From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.nipy: 0.4.0 -> 0.4.2
Date: Wed, 24 Oct 2018 10:54:15 +0000
Message-ID: <48973.c432609645@nixpkgs.nixlore.dev>
In-Reply-To: <48973@nixpkgs.nixlore.dev>
References: <48973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48973#issuecomment-432609645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48973&attempt_id=92b6140e-9281-4363-973a-6dc64c2663c6)

Attempted: python27Packages.nipy

Partial log (click to expand)
```
Requirement already satisfied: setuptools in /nix/store/m5pdr0h09xljb83z1hwh3bbj355pn6zb-python2.7-bootstrapped-pip-18.1/lib/python2.7/site-packages (from kiwisolver>=1.0.1->matplotlib==2.2.3) (40.4.3)
Installing collected packages: matplotlib
Successfully installed matplotlib-2.2.3
/private/tmp/nix-build-python2.7-matplotlib-2.2.3.drv-0/matplotlib-2.2.3
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ff968gxyfiybrylwb22kfs2sq70wdz0f-python2.7-matplotlib-2.2.3/lib
patching script interpreter paths in /nix/store/ff968gxyfiybrylwb22kfs2sq70wdz0f-python2.7-matplotlib-2.2.3
cannot build derivation '/nix/store/884vn9l2w38sdrl7z0srra6yhq7zwpfx-python2.7-nipy-0.4.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/884vn9l2w38sdrl7z0srra6yhq7zwpfx-python2.7-nipy-0.4.2.drv' failed
```
