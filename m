From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sawfish: 1.12.0 -> 1.12.90
Date: Wed, 28 Feb 2018 04:02:46 +0000
Message-ID: <36011.c369114484@nixpkgs.nixlore.dev>
In-Reply-To: <36011@nixpkgs.nixlore.dev>
References: <36011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36011#issuecomment-369114484
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36011&attempt_id=d3401166-569a-4c13-8d6a-9b306d7f911e)

Partial log (click to expand)
```
    .libs/unix_processes.o
ld: 183 duplicate symbols for architecture x86_64
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [Makefile:167: librep.la] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-librep-0.92.7.drv-0/librep_0.92.7/src'
make: *** [Makefile:137: all] Error 1
builder for '/nix/store/4x3hcfm2ci0mdp15sdps4s31nnqg8ygj-librep-0.92.7.drv' failed with exit code 2
cannot build derivation '/nix/store/f4d4n4dpi7vs64asdbqv50gmy5z0pfga-rep-gtk-0.90.8.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/69hflvvzzmw7gcmwpmghvmqfi44cys40-sawfish-1.12.90.drv': 1 dependencies couldn't be built
error: build of '/nix/store/69hflvvzzmw7gcmwpmghvmqfi44cys40-sawfish-1.12.90.drv' failed
```
