From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.broadlink: init at 0.9
Date: Sat, 03 Nov 2018 14:35:21 +0000
Message-ID: <49645.c435592595@nixpkgs.nixlore.dev>
In-Reply-To: <49645@nixpkgs.nixlore.dev>
References: <49645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49645#issuecomment-435592595
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49645&attempt_id=75d61785-72f0-4f68-8f8c-a4f669d9488d)

Attempted: python2.pkgs.broadlink, python3.pkgs.broadlink

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/kg5kfrq8rfpg1yrjczqr787mfd8lq5ma-python3.6-broadlink-0.9
Installing collected packages: broadlink
Successfully installed broadlink-0.9
/private/tmp/nix-build-python2.7-broadlink-0.9.drv-0/broadlink-0.9
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/11ihi1hdv8qclvhjw6qialns88m4d1mb-python2.7-broadlink-0.9/lib
patching script interpreter paths in /nix/store/11ihi1hdv8qclvhjw6qialns88m4d1mb-python2.7-broadlink-0.9
/nix/store/11ihi1hdv8qclvhjw6qialns88m4d1mb-python2.7-broadlink-0.9
/nix/store/kg5kfrq8rfpg1yrjczqr787mfd8lq5ma-python3.6-broadlink-0.9
```
