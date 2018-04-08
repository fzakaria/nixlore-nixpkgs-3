From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceres-solver: 1.12.0 -> 1.14.0
Date: Sun, 08 Apr 2018 04:45:33 +0000
Message-ID: <38596.c379519993@nixpkgs.nixlore.dev>
In-Reply-To: <38596@nixpkgs.nixlore.dev>
References: <38596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38596#issuecomment-379519993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38596&attempt_id=ee129e1a-4a3f-4a8b-9176-debdb42afa38)

Attempted: ceres-solver

Partial log (click to expand)
```
unpacking sources
unpacking source archive /nix/store/2vnkjvzzjck6h82hz2l990isg6san8m5-ceres-solver-1.14.0.tar.gz
source root is ceres-solver-1.14.0
setting SOURCE_DATE_EPOCH to timestamp 1521816284 of file ceres-solver-1.14.0/docs/html/version_history.html
patching sources
configuring
fixing cmake files...
mkdir: cannot create directory 'build': File exists
builder for '/nix/store/zbbbwypx09n399y725lxpm9mgvhx27f2-ceres-solver-1.14.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/zbbbwypx09n399y725lxpm9mgvhx27f2-ceres-solver-1.14.0.drv' failed
```
