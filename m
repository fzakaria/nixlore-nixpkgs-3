From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librep: 0.92.6 -> 0.92.7
Date: Tue, 27 Feb 2018 06:04:19 +0000
Message-ID: <35804.c368757869@nixpkgs.nixlore.dev>
In-Reply-To: <35804@nixpkgs.nixlore.dev>
References: <35804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35804#issuecomment-368757869
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35804&attempt_id=05220542-9eac-4441-b48d-fb2035298e07)

Partial log (click to expand)
```
duplicate symbol ___sigbits in:
    .libs/unix_main.o
    .libs/unix_processes.o
ld: 183 duplicate symbols for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:167: librep.la] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-librep-0.92.7.drv-0/librep_0.92.7/src'
make: *** [Makefile:137: all] Error 1
builder for '/nix/store/4x3hcfm2ci0mdp15sdps4s31nnqg8ygj-librep-0.92.7.drv' failed with exit code 2
error: build of '/nix/store/4x3hcfm2ci0mdp15sdps4s31nnqg8ygj-librep-0.92.7.drv' failed
```
