From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nim: 0.17.2 -> 0.18.0
Date: Sun, 20 May 2018 11:48:06 +0000
Message-ID: <40556.c390475148@nixpkgs.nixlore.dev>
In-Reply-To: <40556@nixpkgs.nixlore.dev>
References: <40556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40556#issuecomment-390475148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40556&attempt_id=07f248cf-2e20-486e-b6dc-f9555a5de557)

Attempted: nim

Partial log (click to expand)
```
[0m[32mPASS: [36mcyclecollector C -d:release                                 [34m (3.79508805 secs)
[0m[32mPASS: [36mcyclecollector C -d:release -d:useRealtimeGC                [34m (3.84099603 secs)
[0m[32mPASS: [36mcyclecollector C --gc:markAndSweep                          [34m (12.75900006 secs)
[0m[32mPASS: [36mcyclecollector C -d:release --gc:markAndSweep               [34m (3.21298003 secs)
[0m[32mPASS: [36mcyclecollector C --gc:boehm                                 [34m (9.23970795 secs)
[0m[32mPASS: [36mcyclecollector C -d:release --gc:boehm                      [34m (1.90424895 secs)
[0m/build/nim-0.18.0/tests/testament/tester html
tests failed
builder for '/nix/store/36p77vifvd0pnlgyly94ff1qh9piknq0-nim-0.18.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/36p77vifvd0pnlgyly94ff1qh9piknq0-nim-0.18.0.drv' failed
```
