From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lensfun: 0.3.2 -> 0.3.95
Date: Tue, 21 Aug 2018 08:52:40 +0000
Message-ID: <43754.c414601179@nixpkgs.nixlore.dev>
In-Reply-To: <43754@nixpkgs.nixlore.dev>
References: <43754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43754#issuecomment-414601179
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43754&attempt_id=a17a6aca-ceeb-4155-aef2-39ef85ec748d)

Attempted: gimpPlugins.ufraw

Partial log (click to expand)
```
dcraw.cc:10298:38: note: ...this statement, but the latter is misleadingly indented as if it is guarded by the 'if'
    if (gamm[0]) gamm[0] = 1/gamm[0]; break;
                                      ^~~~~
make[2]: *** [Makefile:890: dcraw.o] Error 1
make[2]: Leaving directory '/build/ufraw-0.22'
make[1]: *** [Makefile:1026: all-recursive] Error 1
make[1]: Leaving directory '/build/ufraw-0.22'
make: *** [Makefile:581: all] Error 2
builder for '/nix/store/hsknqd5xyc1bn1m48qvxlqdv6n09jl4m-ufraw-0.22.drv' failed with exit code 2
error: build of '/nix/store/hsknqd5xyc1bn1m48qvxlqdv6n09jl4m-ufraw-0.22.drv' failed
```
