From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.cassandra-driver: 3.6.0 -> 3.15.1
Date: Tue, 30 Oct 2018 15:55:12 +0000
Message-ID: <49018.c434358673@nixpkgs.nixlore.dev>
In-Reply-To: <49018@nixpkgs.nixlore.dev>
References: <49018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49018#issuecomment-434358673
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49018&attempt_id=6216c22f-a734-47c4-a93f-7793533f7944)

Attempted: python27Packages.cassandra-driver

Partial log (click to expand)
```
Requirement already satisfied: futures in /nix/store/d3g4qjg3hf9bjrn9qd9jfxii4pzlfziy-python2.7-futures-3.2.0/lib/python2.7/site-packages (from cassandra-driver==3.15.1) (3.2.0)
Requirement already satisfied: six>=1.9 in /nix/store/1slrgar3c0a9vx5af24v65lwfj9k3i9d-python2.7-six-1.11.0/lib/python2.7/site-packages (from cassandra-driver==3.15.1) (1.11.0)
Installing collected packages: cassandra-driver
Successfully installed cassandra-driver-3.15.1
/private/tmp/nix-build-python2.7-cassandra-driver-3.15.1.drv-0/cassandra-driver-3.15.1
post-installation fixup
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/z17kyh0m2lvdpq6pf3r1vkhclbrhwmf2-python2.7-cassandra-driver-3.15.1/lib
patching script interpreter paths in /nix/store/z17kyh0m2lvdpq6pf3r1vkhclbrhwmf2-python2.7-cassandra-driver-3.15.1
/nix/store/z17kyh0m2lvdpq6pf3r1vkhclbrhwmf2-python2.7-cassandra-driver-3.15.1
```
