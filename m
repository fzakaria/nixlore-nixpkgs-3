From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] arrow-cpp: init at 0.8.0
Date: Wed, 21 Mar 2018 01:55:49 +0000
Message-ID: <37196.c374814364@nixpkgs.nixlore.dev>
In-Reply-To: <37196@nixpkgs.nixlore.dev>
References: <37196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37196#issuecomment-374814364
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37196&attempt_id=f6b35cd4-f85d-4df0-b69a-ec9042ade990)

Attempted: python2Packages.pyarrow

Partial log (click to expand)
```
Test failed: <unittest.runner.TextTestResult run=100 errors=3 failures=0>
-- Finished cmake --build for pyarrow
Bundling includes: release/include
('Moving built C-extension', 'release/lib.so', 'to build path', '/build/apache-arrow-0.8.0/python/pyarrow/lib.so')
('Moving built C-extension', 'release/_parquet.so', 'to build path', '/build/apache-arrow-0.8.0/python/pyarrow/_parquet.so')
release/plasma.so
Cython module plasma failure permitted
error: Test failed: <unittest.runner.TextTestResult run=100 errors=3 failures=0>
builder for '/nix/store/zngl15nnb7399bka9xrh51mqwm352120-python2.7-pyarrow-0.8.0.drv' failed with exit code 1
error: build of '/nix/store/zngl15nnb7399bka9xrh51mqwm352120-python2.7-pyarrow-0.8.0.drv' failed
```
