From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.cftime: 1.0.1 -> 1.0.2.1
Date: Sun, 11 Nov 2018 00:58:27 +0000
Message-ID: <49991.c437634464@nixpkgs.nixlore.dev>
In-Reply-To: <49991@nixpkgs.nixlore.dev>
References: <49991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49991#issuecomment-437634464
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49991&attempt_id=795e764e-96a0-4a4e-8671-15b50aa593ed)

Attempted: python27Packages.cftime, python27Packages.netcdf4, python36Packages.boltztrap2, python36Packages.cftime, python36Packages.netcdf4

Partial log (click to expand)
```
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/q1sqikipzjq6gy4j6m46c72xv1vbzdg1-python3.6-BoltzTraP2-18.9.1/lib  /nix/store/q1sqikipzjq6gy4j6m46c72xv1vbzdg1-python3.6-BoltzTraP2-18.9.1/bin
patching script interpreter paths in /nix/store/q1sqikipzjq6gy4j6m46c72xv1vbzdg1-python3.6-BoltzTraP2-18.9.1
checking for references to /build in /nix/store/q1sqikipzjq6gy4j6m46c72xv1vbzdg1-python3.6-BoltzTraP2-18.9.1...
wrapping `/nix/store/q1sqikipzjq6gy4j6m46c72xv1vbzdg1-python3.6-BoltzTraP2-18.9.1/bin/btp2'...
/nix/store/rggnyaqba73na1d8xxj7a58k22da63gp-python2.7-cftime-1.0.2.1
/nix/store/rzc9blv69v588i24mbnc91pyzjbhnijk-python2.7-netCDF4-1.4.1
/nix/store/q1sqikipzjq6gy4j6m46c72xv1vbzdg1-python3.6-BoltzTraP2-18.9.1
/nix/store/p7hks7b8gqmbcbav4lvqajsz196z7dvs-python3.6-cftime-1.0.2.1
/nix/store/wkzp8jzdhi13594b8kx6z74327xbb42v-python3.6-netCDF4-1.4.1
```
