From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smlnj: 110.79 -> 110.84
Date: Sat, 17 Nov 2018 10:04:39 +0000
Message-ID: <50489.c439605256@nixpkgs.nixlore.dev>
In-Reply-To: <50489@nixpkgs.nixlore.dev>
References: <50489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50489#issuecomment-439605256
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50489&attempt_id=1b7829c5-5ea7-4fe3-a223-791dac7c4eac)

Attempted: smlnj

Partial log (click to expand)
```
  "start", referenced from:
     implicit entry/start for main executable
ld: symbol(s) not found for architecture i386
clang-5.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[1]: *** [makefile:375: gen-sizes] Error 1
make[1]: Leaving directory '/private/tmp/nix-build-smlnj-110.84.drv-0/base/runtime/objs'
make: *** [mk.x86-darwin:52: all] Error 2
./config/install.sh: !!! Run-time system build failed for some reason.
builder for '/nix/store/h1917f8vimnw2lza61b3s1dzag3ch0gl-smlnj-110.84.drv' failed with exit code 1
error: build of '/nix/store/h1917f8vimnw2lza61b3s1dzag3ch0gl-smlnj-110.84.drv' failed
```
