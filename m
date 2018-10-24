From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.gsd: 1.5.2 -> 1.5.4
Date: Wed, 24 Oct 2018 15:49:23 +0000
Message-ID: <49025.c432714389@nixpkgs.nixlore.dev>
In-Reply-To: <49025@nixpkgs.nixlore.dev>
References: <49025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49025#issuecomment-432714389
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49025&attempt_id=7b1c1bed-056a-4f54-8d85-dc6e0a1a2eb6)

Attempted: python36Packages.gsd

Partial log (click to expand)
```
Processing ./gsd-1.5.4-cp36-cp36m-macosx_10_6_x86_64.whl
Requirement already satisfied: numpy in /nix/store/wd6nr3a4am08clb3jizca9451dhbkr09-python3.6-numpy-1.15.2/lib/python3.6/site-packages (from gsd==1.5.4) (1.15.2)
Installing collected packages: gsd
Successfully installed gsd-1.5.4
/private/tmp/nix-build-python3.6-gsd-1.5.4.drv-0/gsd-1.5.4
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/40r1xf7qysc1khbyyiqayyq4d4423kbj-python3.6-gsd-1.5.4/lib
patching script interpreter paths in /nix/store/40r1xf7qysc1khbyyiqayyq4d4423kbj-python3.6-gsd-1.5.4
/nix/store/40r1xf7qysc1khbyyiqayyq4d4423kbj-python3.6-gsd-1.5.4
```
