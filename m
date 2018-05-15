From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nim: 0.17.2 -> 0.18.0
Date: Tue, 15 May 2018 22:41:23 +0000
Message-ID: <40556.c389336686@nixpkgs.nixlore.dev>
In-Reply-To: <40556@nixpkgs.nixlore.dev>
References: <40556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40556#issuecomment-389336686
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40556&attempt_id=e4bff088-37c1-4dee-9696-52d0282dd536)

Attempted: nim

Partial log (click to expand)
```
PASS: unicode.nim C                                                (2.81278396 secs)
PASS: unittest.nim C                                               (3.72890306 secs)
PASS: uri.nim C                                                    (2.71527100 secs)
PASS: volatile.nim C                                               (2.51350784 secs)
PASS: xmldom.nim C                                                 (2.75856400 secs)
PASS: xmldomparser.nim C                                           (3.58045912 secs)
PASS: xmlparser.nim C                                              (3.54025602 secs)
PASS: xmltree.nim C                                                (3.08069110 secs)
building of '/nix/store/hi55zssabj9lb140gxjfq16ddbv9whyi-nim-0.18.0.drv' timed out after 1800 seconds
error: build of '/nix/store/hi55zssabj9lb140gxjfq16ddbv9whyi-nim-0.18.0.drv' failed
```
