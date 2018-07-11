From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cysignals: 1.7.1 -> 1.7.2
Date: Wed, 11 Jul 2018 20:24:30 +0000
Message-ID: <43382.c404298423@nixpkgs.nixlore.dev>
In-Reply-To: <43382@nixpkgs.nixlore.dev>
References: <43382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43382#issuecomment-404298423
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43382&attempt_id=049fbc88-93ab-4976-8323-f494a28a45d8)

Attempted: python36Packages.cysignals, python27Packages.cysignals

Partial log (click to expand)
```
shrinking /nix/store/b6032gbskpx7c1zms3hhkyy9bs7gshh3-python3.6-cysignals-1.7.2/lib/python3.6/site-packages/cysignals/pysignals.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/b6032gbskpx7c1zms3hhkyy9bs7gshh3-python3.6-cysignals-1.7.2/lib/python3.6/site-packages/cysignals/signals.cpython-36m-aarch64-linux-gnu.so
shrinking /nix/store/b6032gbskpx7c1zms3hhkyy9bs7gshh3-python3.6-cysignals-1.7.2/lib/python3.6/site-packages/cysignals/tests.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/b6032gbskpx7c1zms3hhkyy9bs7gshh3-python3.6-cysignals-1.7.2/lib  /nix/store/b6032gbskpx7c1zms3hhkyy9bs7gshh3-python3.6-cysignals-1.7.2/bin
patching script interpreter paths in /nix/store/b6032gbskpx7c1zms3hhkyy9bs7gshh3-python3.6-cysignals-1.7.2
checking for references to /build in /nix/store/b6032gbskpx7c1zms3hhkyy9bs7gshh3-python3.6-cysignals-1.7.2...
wrapping `/nix/store/b6032gbskpx7c1zms3hhkyy9bs7gshh3-python3.6-cysignals-1.7.2/bin/cysignals-CSI'...
/nix/store/b6032gbskpx7c1zms3hhkyy9bs7gshh3-python3.6-cysignals-1.7.2
/nix/store/j9rgkmcxxa3axfpg6rs8q26h5ky2dqq9-python2.7-cysignals-1.7.2
```
