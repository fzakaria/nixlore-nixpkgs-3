From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nim: 0.17.2 -> 0.18.0
Date: Tue, 15 May 2018 21:22:54 +0000
Message-ID: <40556.c389317888@nixpkgs.nixlore.dev>
In-Reply-To: <40556@nixpkgs.nixlore.dev>
References: <40556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40556#issuecomment-389317888
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40556&attempt_id=140b170c-8d56-4526-b218-17590c18b545)

Attempted: nim

Partial log (click to expand)
```
[0m[32mPASS: [36mcyclecollector C -d:release -d:useRealtimeGC                [34m (3.80109406 secs)
[0m[32mPASS: [36mcyclecollector C --gc:markAndSweep                          [34m (12.70519304 secs)
[0m[32mPASS: [36mcyclecollector C -d:release --gc:markAndSweep               [34m (3.17882490 secs)
[0m[32mPASS: [36mcyclecollector C --gc:boehm                                 [34m (9.18015599 secs)
[0m[32mPASS: [36mcyclecollector C -d:release --gc:boehm                      [34m (1.86113405 secs)
[0mFAILURE! total: 105 passed: 87 skipped: 0
/build/nim-0.18.0/tests/testament/tester html
tests failed
builder for '/nix/store/z06gxc7y7jrr9z7493dw1xhy8pm85bx7-nim-0.18.0.drv' failed with exit code 1
[31;1merror:[0m build of '/nix/store/z06gxc7y7jrr9z7493dw1xhy8pm85bx7-nim-0.18.0.drv' failed
```
