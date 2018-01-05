From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bullet: upgrade and fix on aarch64
Date: Fri, 05 Jan 2018 23:05:25 +0000
Message-ID: <33494.r87047252@nixpkgs.nixlore.dev>
In-Reply-To: <33494@nixpkgs.nixlore.dev>
References: <33494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33494#pullrequestreview-87047252
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
      _main in main_opengl_single_example.o
  "_useShadowMap", referenced from:
      GL_ShapeDrawer::drawScene(btDiscreteDynamicsWorld const*, bool, int) in GL_ShapeDrawer.o
ld: symbol(s) not found for architecture x86_64
clang-4.0: error: linker command failed with exit code 1 (use -v to see invocation)
make[2]: *** [examples/BasicDemo/CMakeFiles/AppBasicExampleGui.dir/build.make:230: examples/BasicDemo/AppBasicExampleGui] Error 1
make[1]: *** [CMakeFiles/Makefile2:344: examples/BasicDemo/CMakeFiles/AppBasicExampleGui.dir/all] Error 2
make: *** [Makefile:141: all] Error 2
builder for ‘/nix/store/5kisf2hk2rrxr2a234z2rjqf39yc4yzk-bullet-2.87.drv’ failed with exit code 2
error: build of ‘/nix/store/5kisf2hk2rrxr2a234z2rjqf39yc4yzk-bullet-2.87.drv’ failed
```
