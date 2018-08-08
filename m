From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysrim: init at 0.5.8
Date: Wed, 08 Aug 2018 22:31:21 +0000
Message-ID: <44756.c411574377@nixpkgs.nixlore.dev>
In-Reply-To: <44756@nixpkgs.nixlore.dev>
References: <44756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44756#issuecomment-411574377
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44756&attempt_id=debb95c1-bf2a-46a1-81be-4be9f92a47e3)

Attempted: python2.pkgs.pysrim, python3.pkgs.pysrim

Partial log (click to expand)
```
Successfully installed pysrim-0.5.8
/build/pysrim-0.5.8
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ydz4lx6p1dghdcnl1wxcd8yzlzaw3iy3-python3.6-pysrim-0.5.8
strip is /nix/store/zrs21zqcchgyabjf4xfimncdq16njizc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ydz4lx6p1dghdcnl1wxcd8yzlzaw3iy3-python3.6-pysrim-0.5.8/lib
patching script interpreter paths in /nix/store/ydz4lx6p1dghdcnl1wxcd8yzlzaw3iy3-python3.6-pysrim-0.5.8
checking for references to /build in /nix/store/ydz4lx6p1dghdcnl1wxcd8yzlzaw3iy3-python3.6-pysrim-0.5.8...
/nix/store/kcjihj69xwghgz4azqd6zdfwllddgqd4-python2.7-pysrim-0.5.8
/nix/store/ydz4lx6p1dghdcnl1wxcd8yzlzaw3iy3-python3.6-pysrim-0.5.8
```
