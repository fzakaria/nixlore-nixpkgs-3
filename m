From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gede: 2.6.1 -> 2.10.9
Date: Mon, 03 Sep 2018 19:59:23 +0000
Message-ID: <45995.c418185323@nixpkgs.nixlore.dev>
In-Reply-To: <45995@nixpkgs.nixlore.dev>
References: <45995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45995#issuecomment-418185323
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45995&attempt_id=46e84562-2f9b-4fab-bbf6-f4ce2cd34a93)

Attempted: gede

Partial log (click to expand)
```
3 errors generated.
make: *** [Makefile:867: core.o] Error 1
Checking for make...  found in /nix/store/qfag24z6xsr6jkyi8gb4cv62rp945rbk-gnumake-4.2.1/bin
Checking for gcc...  not found!!
Checking for ctags...  found in /nix/store/r4jzzs35n0rlvahs2k2hbhzmpvhf2bva-ctags-816/bin
Detecting Qt version... Qt? found (qmake)
Generating makefile
Compiling (please wait)
builder for '/nix/store/66k9c9ygfn7hi42rjfillaqa72fyn1r3-gede-2.10.9.drv' failed with exit code 1
error: build of '/nix/store/66k9c9ygfn7hi42rjfillaqa72fyn1r3-gede-2.10.9.drv' failed
```
