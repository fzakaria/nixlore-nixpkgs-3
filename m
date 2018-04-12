From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cysignals init
Date: Thu, 12 Apr 2018 11:35:02 +0000
Message-ID: <38781.c380774500@nixpkgs.nixlore.dev>
In-Reply-To: <38781@nixpkgs.nixlore.dev>
References: <38781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38781#issuecomment-380774500
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38781&attempt_id=8dbc329b-b1cb-464b-89d7-78ec0981522c)

Attempted: python2.pkgs.cysignals, python3.pkgs.cysignals

Partial log (click to expand)
```
shrinking /nix/store/v11ayjp0iqcvry1bwbzhf60ilry7vsy8-python3.6-cysignals-1.6.9/lib/python3.6/site-packages/cysignals/alarm.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/v11ayjp0iqcvry1bwbzhf60ilry7vsy8-python3.6-cysignals-1.6.9/lib/python3.6/site-packages/cysignals/pysignals.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/v11ayjp0iqcvry1bwbzhf60ilry7vsy8-python3.6-cysignals-1.6.9/lib/python3.6/site-packages/cysignals/tests.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/v11ayjp0iqcvry1bwbzhf60ilry7vsy8-python3.6-cysignals-1.6.9/lib  /nix/store/v11ayjp0iqcvry1bwbzhf60ilry7vsy8-python3.6-cysignals-1.6.9/bin
patching script interpreter paths in /nix/store/v11ayjp0iqcvry1bwbzhf60ilry7vsy8-python3.6-cysignals-1.6.9
checking for references to /tmp/nix-build-python3.6-cysignals-1.6.9.drv-0 in /nix/store/v11ayjp0iqcvry1bwbzhf60ilry7vsy8-python3.6-cysignals-1.6.9...
wrapping `/nix/store/v11ayjp0iqcvry1bwbzhf60ilry7vsy8-python3.6-cysignals-1.6.9/bin/cysignals-CSI'...
/nix/store/nlbicwcwwkvl1wazirf2am2mvm4zcqdk-python2.7-cysignals-1.6.9
/nix/store/v11ayjp0iqcvry1bwbzhf60ilry7vsy8-python3.6-cysignals-1.6.9
```
