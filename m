From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.sortedcollections: 0.4.2 -> 1.0.1
Date: Wed, 24 Oct 2018 05:04:34 +0000
Message-ID: <48943.c432514032@nixpkgs.nixlore.dev>
In-Reply-To: <48943@nixpkgs.nixlore.dev>
References: <48943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48943#issuecomment-432514032
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48943&attempt_id=38edec11-0d13-43b1-af80-3da69a53b08d)

Attempted: python36Packages.sortedcollections

Partial log (click to expand)
```
Processing ./sortedcollections-1.0.1-py3-none-any.whl
Requirement already satisfied: sortedcontainers in /nix/store/9q260d1qpsnvz9ccn3ic5h22c61229ay-python3.6-sortedcontainers-2.0.5/lib/python3.6/site-packages (from sortedcollections==1.0.1) (2.0.5)
Installing collected packages: sortedcollections
Successfully installed sortedcollections-1.0.1
/private/tmp/nix-build-python3.6-sortedcollections-1.0.1.drv-0/sortedcollections-1.0.1
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8f2nfz03fgrq0cpky2iwf1ivdv81gqkf-python3.6-sortedcollections-1.0.1/lib
patching script interpreter paths in /nix/store/8f2nfz03fgrq0cpky2iwf1ivdv81gqkf-python3.6-sortedcollections-1.0.1
/nix/store/8f2nfz03fgrq0cpky2iwf1ivdv81gqkf-python3.6-sortedcollections-1.0.1
```
