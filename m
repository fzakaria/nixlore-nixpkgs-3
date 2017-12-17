From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ldc: 1.5.0 -> 1.6.0
Date: Sun, 17 Dec 2017 17:15:37 +0000
Message-ID: <32762.r84006028@nixpkgs.nixlore.dev>
In-Reply-To: <32762@nixpkgs.nixlore.dev>
References: <32762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32762#pullrequestreview-84006028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
  CMakeLists.txt:2 (project)


-- Configuring incomplete, errors occurred!
See also "/tmp/nix-build-ldcBuild-1.6.0.drv-0/ldc-1.6.0-src/build/CMakeFiles/CMakeOutput.log".
See also "/tmp/nix-build-ldcBuild-1.6.0.drv-0/ldc-1.6.0-src/build/CMakeFiles/CMakeError.log".
builder for '/nix/store/0drzbnwqxzdkzbqsrqyrwh5vnvlvahrf-ldcBuild-1.6.0.drv' failed with exit code 1
cannot build derivation '/nix/store/7jkpdv4wh4cjb5l8xv9r4msznmmi0n10-ldcUnittests-1.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/y5zpa5jk4rahlmc9vvyr1mq14wa476a2-ldc-1.6.0.drv': 2 dependencies couldn't be built
error: build of '/nix/store/y5zpa5jk4rahlmc9vvyr1mq14wa476a2-ldc-1.6.0.drv' failed
```
