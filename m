From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nim: 0.18.0 -> 0.19.0
Date: Sat, 27 Oct 2018 13:33:02 +0000
Message-ID: <49250.c433620582@nixpkgs.nixlore.dev>
In-Reply-To: <49250@nixpkgs.nixlore.dev>
References: <49250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49250#issuecomment-433620582
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49250&attempt_id=f5a53b8e-3f48-4d59-8732-fe7d9a333d07)

Attempted: nim

Partial log (click to expand)
```
PASS: cyclecollector C -d:release                                  (3.40048289 secs)
PASS: cyclecollector C -d:release -d:useRealtimeGC                 (3.43674994 secs)
PASS: cyclecollector C --gc:markAndSweep                           (2.61317205 secs)
PASS: cyclecollector C -d:release --gc:markAndSweep                (2.97520089 secs)
PASS: cyclecollector C --gc:boehm                                  (1.25764084 secs)
PASS: cyclecollector C -d:release --gc:boehm                       (0.91316295 secs)
/build/nim-0.19.0/tests/testament/tester html
tests failed
builder for '/nix/store/ci71mgmf37hb10k3pjyd5dblak95wy2i-nim-0.19.0.drv' failed with exit code 1
error: build of '/nix/store/ci71mgmf37hb10k3pjyd5dblak95wy2i-nim-0.19.0.drv' failed
```
