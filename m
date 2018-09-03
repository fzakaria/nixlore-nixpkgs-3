From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] Revert "arrow-cpp: 0.9.0 -> 0.10.0"
Date: Mon, 03 Sep 2018 19:50:08 +0000
Message-ID: <45991.c418184198@nixpkgs.nixlore.dev>
In-Reply-To: <45991@nixpkgs.nixlore.dev>
References: <45991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45991#issuecomment-418184198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45991&attempt_id=e5b0a47e-d671-4aa8-a911-f027aa266196)

Attempted: arrow-cpp, python2Packages.pyarrow, python3Packages.pyarrow, parquet-cpp

Partial log (click to expand)
```
Moving built C-extension release/lib.cpython-36m-x86_64-linux-gnu.so to build path /build/apache-arrow-0.9.0/python/pyarrow/lib.cpython-36m-x86_64-linux-gnu.so
Moving built C-extension release/_parquet.cpython-36m-x86_64-linux-gnu.so to build path /build/apache-arrow-0.9.0/python/pyarrow/_parquet.cpython-36m-x86_64-linux-gnu.so
release/_orc.cpython-36m-x86_64-linux-gnu.so
Cython module _orc failure permitted
release/plasma.cpython-36m-x86_64-linux-gnu.so
Cython module plasma failure permitted
/nix/store/0clh1cw6aifz03ryj9bk3a0fvwcwzv5k-arrow-cpp-0.9.0
/nix/store/r3j3hbm5q8vj1fpjp3s0l5k5hdjbdbdy-python2.7-pyarrow-0.9.0
/nix/store/wf8asgp0qc0gnnim3l71wci5ckg27p3a-python3.6-pyarrow-0.9.0
/nix/store/p293a679zvp7fsw2s400lvvbi9mfzrs2-parquet-cpp-1.4.0
```
