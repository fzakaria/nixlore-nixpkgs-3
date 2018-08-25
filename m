From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sequeler: 0.5.9 -> 0.6.0
Date: Sat, 25 Aug 2018 06:59:25 +0000
Message-ID: <45617.c415946262@nixpkgs.nixlore.dev>
In-Reply-To: <45617@nixpkgs.nixlore.dev>
References: <45617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45617#issuecomment-415946262
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45617&attempt_id=30ece711-ad95-43db-a5c3-e5b9b7219393)

Attempted: sequeler

Partial log (click to expand)
```
 ^
make[2]: *** [Makefile:663: parser.lo] Error 1
make[2]: *** Waiting for unfinished jobs....
make[2]: Leaving directory '/build/libgda-5.2.4/libgda/sql-parser'
make[1]: *** [Makefile:1222: all-recursive] Error 1
make[1]: Leaving directory '/build/libgda-5.2.4/libgda'
make: *** [Makefile:734: all-recursive] Error 1
builder for '/nix/store/dk2h84yixnaj14nvynv0jb54lvckic90-libgda-5.2.4.drv' failed with exit code 2
cannot build derivation '/nix/store/3vr4vnm28wk4l09wr1ajfsc3j8axflm5-sequeler-0.6.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/3vr4vnm28wk4l09wr1ajfsc3j8axflm5-sequeler-0.6.0.drv' failed
```
