From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smlnj: 110.79 -> 110.84
Date: Sat, 17 Nov 2018 10:25:26 +0000
Message-ID: <50489.c439606359@nixpkgs.nixlore.dev>
In-Reply-To: <50489@nixpkgs.nixlore.dev>
References: <50489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50489#issuecomment-439606359
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50489&attempt_id=40292aa4-b68f-4e56-8453-d5bf297bcf38)

Attempted: manticore

Partial log (click to expand)
```
     implicit entry/start for main executable
ld: symbol(s) not found for architecture i386
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [makefile:375: gen-sizes] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-smlnj-110.84.drv-0/base/runtime/objs'
make: *** [mk.x86-darwin:52: all] Error 2
./config/install.sh: !!! Run-time system build failed for some reason.
builder for '/nix/store/h1917f8vimnw2lza61b3s1dzag3ch0gl-smlnj-110.84.drv' failed with exit code 1
cannot build derivation '/nix/store/vq482xippldzbv7q4bar16g48hqc8y4k-manticore-2017.08.22.drv': 1 dependencies couldn't be built
error: build of '/nix/store/vq482xippldzbv7q4bar16g48hqc8y4k-manticore-2017.08.22.drv' failed
```
