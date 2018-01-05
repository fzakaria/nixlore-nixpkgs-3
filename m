From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vdrift: fix build, allow parallel building
Date: Fri, 05 Jan 2018 21:38:31 +0000
Message-ID: <33070.r87030565@nixpkgs.nixlore.dev>
In-Reply-To: <33070@nixpkgs.nixlore.dev>
References: <33070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33070#pullrequestreview-87030565
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
[ 31%] Linking CXX shared library libBulletCollision.so
[ 31%] Built target BulletCollision
[ 31%] Linking CXX shared library libgtest.so
[ 31%] Built target gtest
[ 31%] Linking CXX shared library libOpenGLWindow.so
[ 31%] Built target OpenGLWindow
make: *** [Makefile:141: all] Error 2
builder for '/nix/store/vxicpzqdfhnk001j6ddqnp9qyr637yj8-bullet-2.86.1.drv' failed with exit code 2
cannot build derivation '/nix/store/0p4qamlw3rls25k7rxff7zdnk0lwkxiv-vdrift-git.drv': 1 dependencies couldn't be built
error: build of '/nix/store/0p4qamlw3rls25k7rxff7zdnk0lwkxiv-vdrift-git.drv' failed
```
