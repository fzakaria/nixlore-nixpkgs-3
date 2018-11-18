From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.stripe: 2.6.0 -> 2.10.1
Date: Sun, 18 Nov 2018 16:05:55 +0000
Message-ID: <50602.c439703881@nixpkgs.nixlore.dev>
In-Reply-To: <50602@nixpkgs.nixlore.dev>
References: <50602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50602#issuecomment-439703881
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50602&attempt_id=84dbfd2b-c0ae-4e27-8397-3c149e5f5ad0)

Attempted: python36Packages.stripe

Partial log (click to expand)
```
Requirement already satisfied: certifi>=2017.4.17 in /nix/store/9j3gfa7by9id4s06hn66s3vrw0jih1yj-python3.6-certifi-2018.8.24/lib/python3.6/site-packages (from requests>=2; python_version >= "3.0"->stripe==2.10.1) (2018.8.24)
Requirement already satisfied: urllib3<1.24,>=1.21.1 in /nix/store/3i735znivwmy0lbrv6rb6wdrchavi4ss-python3.6-urllib3-1.23/lib/python3.6/site-packages (from requests>=2; python_version >= "3.0"->stripe==2.10.1) (1.23)
Installing collected packages: stripe
Successfully installed stripe-2.10.1
/private/tmp/nix-build-python3.6-stripe-2.10.1.drv-0/stripe-2.10.1
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jai4gs71m75ban98d2dxxpazwn3w1px5-python3.6-stripe-2.10.1/lib
patching script interpreter paths in /nix/store/jai4gs71m75ban98d2dxxpazwn3w1px5-python3.6-stripe-2.10.1
/nix/store/jai4gs71m75ban98d2dxxpazwn3w1px5-python3.6-stripe-2.10.1
```
