From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.multiprocess: 0.70.4 -> 0.70.6.1
Date: Wed, 15 Aug 2018 04:08:16 +0000
Message-ID: <45047.c413088653@nixpkgs.nixlore.dev>
In-Reply-To: <45047@nixpkgs.nixlore.dev>
References: <45047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45047#issuecomment-413088653
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45047&attempt_id=ed297e71-4e7d-4f28-8baa-102e1a63336d)

Attempted: python2Packages.multiprocess, python3Packages.multiprocess.

Partial log (click to expand)
```
/build/multiprocess-0.70.6.1
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/nmmw7483nm33y5czw1ds0w26byyi6y5n-python3.6-multiprocess-0.70.6.1
shrinking /nix/store/nmmw7483nm33y5czw1ds0w26byyi6y5n-python3.6-multiprocess-0.70.6.1/lib/python3.6/site-packages/_multiprocess.cpython-36m-aarch64-linux-gnu.so
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nmmw7483nm33y5czw1ds0w26byyi6y5n-python3.6-multiprocess-0.70.6.1/lib
patching script interpreter paths in /nix/store/nmmw7483nm33y5czw1ds0w26byyi6y5n-python3.6-multiprocess-0.70.6.1
checking for references to /build in /nix/store/nmmw7483nm33y5czw1ds0w26byyi6y5n-python3.6-multiprocess-0.70.6.1...
/nix/store/grp7fdj9xvla9frp2w5xzdf5ci4sayxb-python2.7-multiprocess-0.70.6.1
/nix/store/nmmw7483nm33y5czw1ds0w26byyi6y5n-python3.6-multiprocess-0.70.6.1
```
