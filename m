From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib2geom: init at 1.0
Date: Mon, 12 Nov 2018 22:09:21 +0000
Message-ID: <50286.c438045704@nixpkgs.nixlore.dev>
In-Reply-To: <50286@nixpkgs.nixlore.dev>
References: <50286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50286#issuecomment-438045704
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50286&attempt_id=81fd7340-8ecb-45f2-8b3a-1dda690233c2)

Attempted: lib2geom

Partial log (click to expand)
```
         17 - sbasis-test (Child aborted)
         18 - sbasis-text-test (Child aborted)
         19 - root-find-test (Child aborted)
         20 - implicitization-test (Child aborted)
Errors while running CTest
FAILED: CMakeFiles/test.util
cd /tmp/nix-build-lib2geom-1.0.0.drv-0/lib2geom-1.0.0/build && /nix/store/q3njfqg1nicir8gy5s5pqy9rqyyznxfg-cmake-3.12.1/bin/ctest --force-new-ctest-process
ninja: build stopped: subcommand failed.
builder for '/nix/store/bqghm7jahd5d44v2bz73q6cl9pj8pqi4-lib2geom-1.0.0.drv' failed with exit code 1
error: build of '/nix/store/bqghm7jahd5d44v2bz73q6cl9pj8pqi4-lib2geom-1.0.0.drv' failed
```
