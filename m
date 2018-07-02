From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coreutils: 8.29 -> 8.30
Date: Mon, 02 Jul 2018 18:43:02 +0000
Message-ID: <42880.c401897158@nixpkgs.nixlore.dev>
In-Reply-To: <42880@nixpkgs.nixlore.dev>
References: <42880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42880#issuecomment-401897158
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42880&attempt_id=4999e852-e9e4-41b2-80f8-47a73c2e8598)

Attempted: coreutils

Partial log (click to expand)
```
Makefile:12212: recipe for target 'check-am' failed
make[2]: *** [check-am] Error 2
make[2]: Leaving directory '/build/coreutils-8.30'
Makefile:11737: recipe for target 'check-recursive' failed
make[1]: *** [check-recursive] Error 1
make[1]: Leaving directory '/build/coreutils-8.30'
Makefile:12214: recipe for target 'check' failed
make: *** [check] Error 2
builder for '/nix/store/amk03bf7vdxmg1fckw9zdajpfpybpwsg-coreutils-8.30.drv' failed with exit code 2
error: build of '/nix/store/amk03bf7vdxmg1fckw9zdajpfpybpwsg-coreutils-8.30.drv' failed
```
