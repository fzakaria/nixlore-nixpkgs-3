From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.cysignals: 1.6.9 -> 1.7.1
Date: Fri, 27 Apr 2018 16:58:06 +0000
Message-ID: <39614.c385031165@nixpkgs.nixlore.dev>
In-Reply-To: <39614@nixpkgs.nixlore.dev>
References: <39614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39614#issuecomment-385031165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39614&attempt_id=d13118f4-2186-4406-92a2-33463c336236)

Attempted: python2.pkgs.cysignals, python3.pkgs.cysignals

Partial log (click to expand)
```
shrinking /nix/store/03qvzlyilfs9ydq6cndy0zs8hhrigb2b-python3.6-cysignals-1.7.1/lib/python3.6/site-packages/cysignals/signals.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/03qvzlyilfs9ydq6cndy0zs8hhrigb2b-python3.6-cysignals-1.7.1/lib/python3.6/site-packages/cysignals/pysignals.cpython-36m-x86_64-linux-gnu.so
shrinking /nix/store/03qvzlyilfs9ydq6cndy0zs8hhrigb2b-python3.6-cysignals-1.7.1/lib/python3.6/site-packages/cysignals/pselect.cpython-36m-x86_64-linux-gnu.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/03qvzlyilfs9ydq6cndy0zs8hhrigb2b-python3.6-cysignals-1.7.1/lib  /nix/store/03qvzlyilfs9ydq6cndy0zs8hhrigb2b-python3.6-cysignals-1.7.1/bin
patching script interpreter paths in /nix/store/03qvzlyilfs9ydq6cndy0zs8hhrigb2b-python3.6-cysignals-1.7.1
checking for references to /build in /nix/store/03qvzlyilfs9ydq6cndy0zs8hhrigb2b-python3.6-cysignals-1.7.1...
wrapping `/nix/store/03qvzlyilfs9ydq6cndy0zs8hhrigb2b-python3.6-cysignals-1.7.1/bin/cysignals-CSI'...
/nix/store/hvblkp4p283h7nsmsk4rziqj9svcblc2-python2.7-cysignals-1.7.1
/nix/store/03qvzlyilfs9ydq6cndy0zs8hhrigb2b-python3.6-cysignals-1.7.1
```
