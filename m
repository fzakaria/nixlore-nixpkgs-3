From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] liquidwar: fix build
Date: Thu, 20 Sep 2018 21:59:09 +0000
Message-ID: <47064.c423347732@nixpkgs.nixlore.dev>
In-Reply-To: <47064@nixpkgs.nixlore.dev>
References: <47064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47064#issuecomment-423347732
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47064&attempt_id=e421a1a7-75e5-45d2-bd43-32d718c3b3d8)

Attempted: liquidwar

Partial log (click to expand)
```
[ 55%] Built target stdutil
[ 56%] Linking CXX shared module ../libvirtual.so
[ 56%] Built target virtual
[ 57%] Linking CXX shared module ../libwidgets.so
[ 57%] Built target widgets
make[1]: *** [CMakeFiles/Makefile2:100: CMakeFiles/csound64.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/kmmb754plqwknvjz1djclfnxklyz3jya-csound-6.11.0.drv' failed with exit code 2
cannot build derivation '/nix/store/cr2z0hp65f029d8dfw5fn0vf2cfn8kn8-liquidwar6-0.6.3902.drv': 1 dependencies couldn't be built
error: build of '/nix/store/cr2z0hp65f029d8dfw5fn0vf2cfn8kn8-liquidwar6-0.6.3902.drv' failed
```
