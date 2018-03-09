From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpfr: 3.1.6 -> 4.0.1
Date: Fri, 09 Mar 2018 16:35:44 +0000
Message-ID: <36620.c371865488@nixpkgs.nixlore.dev>
In-Reply-To: <36620@nixpkgs.nixlore.dev>
References: <36620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36620#issuecomment-371865488
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36620&attempt_id=b6c89a60-46bc-4ee6-bf01-52c0f478c40f)

Partial log (click to expand)
```
[ 51%] Building CXX object lib/Frontend/Rewrite/CMakeFiles/clangRewriteFrontend.dir/InclusionRewriter.cpp.o
[ 51%] Building CXX object lib/Frontend/Rewrite/CMakeFiles/clangRewriteFrontend.dir/RewriteMacros.cpp.o
[ 51%] Building CXX object lib/Frontend/Rewrite/CMakeFiles/clangRewriteFrontend.dir/RewriteModernObjC.cpp.o
[ 51%] Building CXX object lib/Frontend/Rewrite/CMakeFiles/clangRewriteFrontend.dir/RewriteObjC.cpp.o
[ 51%] Building CXX object lib/Frontend/Rewrite/CMakeFiles/clangRewriteFrontend.dir/RewriteTest.cpp.o
building of '/nix/store/qr07kib8jg14akbm45ajbkxfqvjvv2pw-clang-5.0.1.drv' timed out after 1800 seconds
cannot build derivation '/nix/store/dzbrfaj1lk2nb73p2ijlscbhayi06b9f-clang-wrapper-5.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3wpgrjsd3y186f80j92bjzi2hd76g5fj-stdenv-darwin.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/l861l6767fh9kpv46l2cz61nsbgj1prd-mpfr-4.0.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/l861l6767fh9kpv46l2cz61nsbgj1prd-mpfr-4.0.1.drv' failed
```
