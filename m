From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpcs3: init at 2018-02-23
Date: Sat, 24 Feb 2018 22:21:27 +0000
Message-ID: <35490.c368264942@nixpkgs.nixlore.dev>
In-Reply-To: <35490@nixpkgs.nixlore.dev>
References: <35490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35490#issuecomment-368264942
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35490&attempt_id=8d82faa1-fad3-4dcf-8aa3-1f2dedf076af)

Partial log (click to expand)
```
  /build/rpcs3-41bd072/build/rpcs3/cotire/rpcs3_CXX_prefix.hxx.
Call Stack (most recent call first):
  cmake_modules/cotire.cmake:3558 (cotire_precompile_prefix_header)


make[2]: *** [rpcs3/CMakeFiles/rpcs3.dir/build.make:64: rpcs3/cotire/rpcs3_CXX_prefix.hxx.gch] Error 1
make[1]: *** [CMakeFiles/Makefile2:145: rpcs3/CMakeFiles/rpcs3.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/2dr1ndmq75kd83j7xb6ybvyjlsi0izlb-rpcs3-2018-02-23.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/2dr1ndmq75kd83j7xb6ybvyjlsi0izlb-rpcs3-2018-02-23.drv' failed
```
