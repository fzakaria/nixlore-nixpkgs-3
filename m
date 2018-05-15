From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nim: 0.17.2 -> 0.18.0
Date: Tue, 15 May 2018 21:14:21 +0000
Message-ID: <40556.c389315665@nixpkgs.nixlore.dev>
In-Reply-To: <40556@nixpkgs.nixlore.dev>
References: <40556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40556#issuecomment-389315665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40556&attempt_id=0bc36c07-e0ee-46d5-b4f8-30d43cbcfe3a)

Attempted: nim

Partial log (click to expand)
```
PASS: uri.nim C                                                    (2.95917988 secs)
PASS: volatile.nim C                                               (2.73844409 secs)
PASS: xmldom.nim C                                                 (3.06017900 secs)
PASS: xmldomparser.nim C                                           (3.60376310 secs)
PASS: xmlparser.nim C                                              (3.57112694 secs)
PASS: xmltree.nim C                                                (3.28476787 secs)
/build/nim-0.18.0/tests/testament/tester html
tests failed
builder for '/nix/store/1dax1vkmypyxwd8cshgim67nh1sjqmi9-nim-0.18.0.drv' failed with exit code 1
error: build of '/nix/store/1dax1vkmypyxwd8cshgim67nh1sjqmi9-nim-0.18.0.drv' failed
```
