From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sawfish: 1.12.0 -> 1.12.90
Date: Thu, 15 Mar 2018 13:50:12 +0000
Message-ID: <37109.c373381880@nixpkgs.nixlore.dev>
In-Reply-To: <37109@nixpkgs.nixlore.dev>
References: <37109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37109#issuecomment-373381880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37109&attempt_id=9bf9daf4-7a8e-408a-a1fb-880e5c26090f)

Attempted: sawfish

Partial log (click to expand)
```
    .libs/unix_processes.o
ld: 183 duplicate symbols for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:167: librep.la] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-librep-0.92.7.drv-0/librep_0.92.7/src'
make: *** [Makefile:137: all] Error 1
builder for '/nix/store/mm399m9ahd78q4hknpj81vwh1jc7j37d-librep-0.92.7.drv' failed with exit code 2
cannot build derivation '/nix/store/ca19ci187ydi7j2cmd2fsln7a90nmxr1-rep-gtk-0.90.8.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5cz05r444nqcja441axcnavx6lx2kqxw-sawfish-1.12.90.drv': 1 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/5cz05r444nqcja441axcnavx6lx2kqxw-sawfish-1.12.90.drv' failed
```
