From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [17.09] openssl{,1_1_0} update (1.0.2o, 1.1.0h)
Date: Tue, 27 Mar 2018 23:05:54 +0000
Message-ID: <37947.c376704242@nixpkgs.nixlore.dev>
In-Reply-To: <37947@nixpkgs.nixlore.dev>
References: <37947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37947#issuecomment-376704242
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37947&attempt_id=09eacc10-e7c8-4ac5-a0e2-e1f96f9c5ae4)

Attempted: openssl, openssl_1_1_0

Partial log (click to expand)
```
[ 54%] Building HexagonGenDisassemblerTables.inc...
[ 54%] Building CXX object lib/Transforms/Scalar/CMakeFiles/LLVMScalarOpts.dir/NewGVN.cpp.o
building of '/nix/store/mc5yr4w9873qdwz0sh4bbd26lw653rp5-llvm-4.0.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/1y8f0y6284fk1zfp80yaswbgbhh2m1yx-clang-4.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8ng1ld2fc67dfykkvak5w47qdz9s8i31-clang-wrapper-4.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2sg1ir2p7z7y8n1mawsi23sg85n28s64-stdenv-darwin.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/52afachkg4gh79njhip2xjhagbyf3cqq-perl-5.24.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bdbn08bdc6x2hb4kfjcszv73xzh6i50h-openssl-1.0.2o.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0q99gbp3b238hil5r912jhs6zqvakm0f-openssl-1.1.0h.drv': 2 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/0q99gbp3b238hil5r912jhs6zqvakm0f-openssl-1.1.0h.drv', '/nix/store/bdbn08bdc6x2hb4kfjcszv73xzh6i50h-openssl-1.0.2o.drv' failed
```
