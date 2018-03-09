From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grpc: 1.9.1 -> 1.10.0
Date: Fri, 09 Mar 2018 00:14:20 +0000
Message-ID: <36585.c371669776@nixpkgs.nixlore.dev>
In-Reply-To: <36585@nixpkgs.nixlore.dev>
References: <36585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36585#issuecomment-371669776
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36585&attempt_id=29494141-0a35-413e-85ef-9a3e652da3bd)

Partial log (click to expand)
```
source root is gflags-2.2.1
setting SOURCE_DATE_EPOCH to timestamp 1499794234 of file gflags-2.2.1/test/nc/gflags_nc.cc
patching sources
configuring
fixing cmake files...
mkdir: cannot create directory 'build': File exists
builder for '/nix/store/ibj2727vg0k1iny8xjzprq59hk2niwi7-gflags-2.2.1.drv' failed with exit code 1
100 12.5M  100 12.5M    0     0  4402k      0  0:00:02  0:00:02 --:--:-- 9092k
cannot build derivation '/nix/store/maxjhibbchbjzdv9x283sdb198awniby-grpc-1.10.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/maxjhibbchbjzdv9x283sdb198awniby-grpc-1.10.0.drv' failed
```
