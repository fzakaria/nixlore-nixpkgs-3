From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jumanpp: init at 1.02
Date: Tue, 17 Apr 2018 21:03:59 +0000
Message-ID: <39056.c382145402@nixpkgs.nixlore.dev>
In-Reply-To: <39056@nixpkgs.nixlore.dev>
References: <39056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39056#issuecomment-382145402
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39056&attempt_id=d2ff23ee-20a3-4cc1-8393-db8ede115a5f)

Attempted: jumanpp

Partial log (click to expand)
```
g++: error: unrecognized command line option '-m64'
make[3]: *** [Makefile:486: charlattice.o] Error 1
make[3]: Leaving directory '/build/jumanpp-1.02/src'
make[2]: *** [Makefile:519: all-recursive] Error 1
make[2]: Leaving directory '/build/jumanpp-1.02/src'
make[1]: *** [Makefile:347: all] Error 2
make[1]: Leaving directory '/build/jumanpp-1.02/src'
make: *** [Makefile:473: all-recursive] Error 1
builder for '/nix/store/712x4wx1ndx0vsbcz9anly1pwwzizg7k-jumanpp.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/712x4wx1ndx0vsbcz9anly1pwwzizg7k-jumanpp.drv' failed
```
