From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.cassandra-driver: 3.6.0 -> 3.15.1
Date: Wed, 24 Oct 2018 14:39:04 +0000
Message-ID: <49018.c432685021@nixpkgs.nixlore.dev>
In-Reply-To: <49018@nixpkgs.nixlore.dev>
References: <49018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49018#issuecomment-432685021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49018&attempt_id=f01cd739-2aa4-484a-a07e-e0447ebe32a9)

Attempted: python36Packages.cassandra-driver

Partial log (click to expand)
```
Processing ./cassandra_driver-3.15.1-cp36-cp36m-macosx_10_6_x86_64.whl
Requirement already satisfied: six>=1.9 in /nix/store/3amg4b41sqz4vjfqyzsbrm8gmqr6skj0-python3.6-six-1.11.0/lib/python3.6/site-packages (from cassandra-driver==3.15.1) (1.11.0)
Installing collected packages: cassandra-driver
Successfully installed cassandra-driver-3.15.1
/private/tmp/nix-build-python3.6-cassandra-driver-3.15.1.drv-0/cassandra-driver-3.15.1
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/i2scfbjjr19njk2k074ipg6n97mb0icp-python3.6-cassandra-driver-3.15.1/lib
patching script interpreter paths in /nix/store/i2scfbjjr19njk2k074ipg6n97mb0icp-python3.6-cassandra-driver-3.15.1
/nix/store/i2scfbjjr19njk2k074ipg6n97mb0icp-python3.6-cassandra-driver-3.15.1
```
