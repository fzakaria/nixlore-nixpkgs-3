From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.stripe: 2.6.0 -> 2.10.1
Date: Sun, 18 Nov 2018 20:13:02 +0000
Message-ID: <50602.c439721980@nixpkgs.nixlore.dev>
In-Reply-To: <50602@nixpkgs.nixlore.dev>
References: <50602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50602#issuecomment-439721980
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50602&attempt_id=db4320a3-c259-4141-b615-ea49c05796dd)

Attempted: python27Packages.stripe

Partial log (click to expand)
```
Requirement already satisfied: ipaddress; python_version < "3" in /nix/store/3kcx1cwvr8d6xxing02qq3annrarvzyk-python2.7-ipaddress-1.0.18/lib/python2.7/site-packages (from cryptography>=1.3.4; extra == "security"->requests[security]>=2; python_version < "3.0"->stripe==2.10.1) (1.0.18)
Requirement already satisfied: pycparser in /nix/store/k6mldda1hx5piddklg8094hx2m10pgrk-python2.7-pycparser-2.18/lib/python2.7/site-packages (from cffi!=1.11.3,>=1.7->cryptography>=1.3.4; extra == "security"->requests[security]>=2; python_version < "3.0"->stripe==2.10.1) (2.18)
Installing collected packages: stripe
Successfully installed stripe-2.10.1
/private/tmp/nix-build-python2.7-stripe-2.10.1.drv-0/stripe-2.10.1
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/62sbna2himy3j0p909qqpszcns5kqvbm-python2.7-stripe-2.10.1/lib
patching script interpreter paths in /nix/store/62sbna2himy3j0p909qqpszcns5kqvbm-python2.7-stripe-2.10.1
/nix/store/62sbna2himy3j0p909qqpszcns5kqvbm-python2.7-stripe-2.10.1
```
