From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: Remove dynamiccompile tests for Darwin too
Date: Wed, 10 Jan 2018 21:56:13 +0000
Message-ID: <33723.r87993660@nixpkgs.nixlore.dev>
In-Reply-To: <33723@nixpkgs.nixlore.dev>
References: <33723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33723#pullrequestreview-87993660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
  CMakeLists.txt:2 (project)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-ldcBuild-1.7.0.drv-0/ldc-1.7.0-src/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-ldcBuild-1.7.0.drv-0/ldc-1.7.0-src/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/zs77inzs55rf68fvz0x0w0ckw5ic6g1f-ldcBuild-1.7.0.drv' failed with exit code 1
cannot build derivation '/nix/store/s1m7fsn4z25lrkqnr0gd0fnhzg3z1svd-ldcUnittests-1.7.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k9vmma4bvb8kr3pjk12r8iryjwnm7v1q-ldc-1.7.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/k9vmma4bvb8kr3pjk12r8iryjwnm7v1q-ldc-1.7.0.drv' failed
```
