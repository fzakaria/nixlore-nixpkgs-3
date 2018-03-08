From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmsh: 3.0.5 -> 3.0.6
Date: Thu, 08 Mar 2018 19:51:20 +0000
Message-ID: <36553.c371603469@nixpkgs.nixlore.dev>
In-Reply-To: <36553@nixpkgs.nixlore.dev>
References: <36553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36553#issuecomment-371603469
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36553&attempt_id=f344c9f7-8cae-4603-a8dc-1f3581fb62f4)

Partial log (click to expand)
```
/tmp/nix-build-gmsh-3.0.6.drv-0/gmsh-3.0.6-source/contrib/MeshOptimizer/MeshOpt.cpp:243:34: note: treat the string as an argument to avoid this
    sprintf(_optHistory.front(), _iterHistory.back());
                                 ^
                                 "%s",
2 errors generated.
make[2]: *** [CMakeFiles/gmsh.dir/build.make:10287: CMakeFiles/gmsh.dir/contrib/MeshOptimizer/MeshOpt.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:900: CMakeFiles/gmsh.dir/all] Error 2
make: *** [Makefile:163: all] Error 2
builder for '/nix/store/9mhaqxxwbs5wpcagpyrda8i3bgqlglbj-gmsh-3.0.6.drv' failed with exit code 2
error: build of '/nix/store/9mhaqxxwbs5wpcagpyrda8i3bgqlglbj-gmsh-3.0.6.drv' failed
```
